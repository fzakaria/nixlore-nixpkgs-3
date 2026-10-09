From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Fri, 09 Oct 2026 15:28:33 +0000
Message-ID: <570970.c6083974982@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#issuecomment-6083974982
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009152833.-WI0psH-RMifUlZskWWXdnvscAvKOOM5tG7naMmr_FY@z>

Thanks for the review — and sorry for the slow reply.

**`default.nix:24` (unnecessary comment).** Agreed — removed in the updated revision.

**`default.nix:57` (symlinks instead of `buildInputs`).** This is the point we were least sure about, so we looked into it rather than guess. What we can observe:

- `pkgs/applications/video/kodi/wrapper.nix` assembles Kodi's `PYTHONPATH` from exactly two things: `requiredPythonPath` (a fixed `pillow` + `pycryptodome` from `kodi.pythonPackages`) and `additionalPythonPath`, which is `"${addon}${addonDir}/${addon.namespace}/${addon.pythonPath}"` for each add-on exposing `passthru.pythonPath` — a path *inside* the add-on output.
- `requiredKodiAddons` in `pkgs/top-level/kodi-packages.nix` keeps only add-ons (`hasKodiAddon`), so a Python derivation placed in `buildInputs`/`propagatedBuildInputs` is dropped before either of those lists is built.
- We also tried Kodi itself, with a test add-on that has a `lib/` of its own and declares `<extension point="xbmc.python.module" library="lib" />`: Kodi does not add that directory to the interpreter it runs the add-on in (`sys.path` starts with the add-on root, no `lib/`). It does add it for add-ons that *depend* on such an add-on.

In other words, every route we could find ends with the module living inside an add-on's own file tree — which is why `yt_dlp`/`yt_dlp_ejs` are materialised under `lib/`.

For context, the symlink itself is not new here: #420504 introduced it for this add-on in 0.9.924, on `SuperSandro2000`'s review suggestion to symlink rather than copy. It worked then because `service.py` appended its own `lib/` to `sys.path` (`sys.path.append(os.path.join(dir_path, 'lib'))`), and 0.10.0 removed both the bundled module and that append — `core/ytdlp_manager.py` now states that the location "is a packaging concern: the addon only asks whether it can be imported. Nothing is added to sys.path here." That is why `passthru.pythonPath` was added in this update.

**`default.nix:62` (`yq-go` instead of regex).** Agreed, adopted: the defaults are now set with `yq -p=xml -o=xml` and read back afterwards (`yq -o=json -r`), so a default that does not land fails the build instead of passing silently. We compared the result with the previous `sed` output: semantically identical (the XML tool only reindents the file).

**`default.nix:67` (`passthru.pythonPath` possibly unnecessary).** We believe it is still needed: the add-on imports `yt_dlp` itself, and `pythonPath` is the only thing that puts its `lib/` on `PYTHONPATH`. Kodi itself never adds an add-on's own `lib/` directory (see above).

We may well be wrong about the symlink and `pythonPath` — and we would rather be told so than keep something we cannot justify. If you have a mechanism in mind that makes either unnecessary, we would be glad to hear it and happy to rework the PR accordingly.

Disclosure (automation/AI policy): this reply was prepared with the assistance of an LLM tool — Hermes Agent, primary model `deepseek-v4.1-flash` — and reviewed, verified and posted by me.
