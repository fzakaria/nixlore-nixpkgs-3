From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Fri, 25 Dec 2026 21:38:37 +0000
Message-ID: <570970.c8077029193@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#issuecomment-8077029193
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

**`ytdlp_source = "stable"` / `"nightly"` and Deno.** You are right that the managed sources do not see the Nixpkgs Deno: the baked-in path is a nixpkgs patch to `yt_dlp/utils/_jsruntime.py` (`_determine_runtime_path(self._path, 'deno')` → `${deno}/bin/deno`), and the add-on's downloaded upstream yt-dlp does not have it; upstream falls back to `deno` on `PATH`, and Kodi's wrapper only sets `PYTHONPATH`, `KODI_HOME` and `LD_LIBRARY_PATH`. With `deno_autodownload = false`, `deno_manager.get_ydl_opts()` got `None` from `shutil.which("deno")` and returned `{}`, so the managed yt-dlp had no JS runtime and YouTube JS challenges would fail.

Adopted in `91af733956c6`: `core/deno_manager.py`'s `_find_in_path()` now returns `shutil.which("deno") or "<deno>/bin/deno"` (a `substituteInPlace` in `postPatch`). Verified in the built add-on: with no `deno` on `PATH`, `_find_in_path()` returns `/nix/store/…-deno-2.9.8/bin/deno`, and `get_ydl_opts(auto_download=False, requested_version="latest")` now yields `js_runtimes.deno.path` pointing at it — so both system and managed sources pass an explicit runtime path to yt-dlp. The upstream test suite still passes (469 passed, 1 skipped).

**Deno buttons.** Also done in `91af733956c6`: `deno_select_version_action` and `deno_update_now_action` now get `<enable>false</enable>`, like `ytdlp_source` and `deno_autodownload`. Kodi reads this child element in `CSetting::Deserialize` and disables the control in `CGUIControlBaseSetting::Update`, so the two buttons (and the settings) are grayed out. They were live download paths: `_install_runtime_version` calls `get_ydl_opts(auto_download=True, requested_version=…, force_refresh_latest=True)`, which downloads an upstream Deno into addon_data regardless of `deno_autodownload`, and that binary does not run on NixOS.

**The `yt_dlp_ejs` link.** We checked again and think it is still needed for the no-runtime-download property. yt-dlp 2026.12.12 (and 2026.08.19) vendors `yt_dlp/extractor/youtube/jsc/_builtin/vendor/yt.solver.core.js` and two small `yt.solver.{deno,bun}.lib.js` shims that import npm packages (`meriyah`, `astring`), but it does **not** ship `yt.solver.lib.js` / `yt.solver.lib.min.js`. So `_builtin_source(ScriptType.LIB)` returns `None`, and `_get_script` tries PYPACKAGE (`yt_dlp_ejs`), cache, then WEB (a GitHub release download, only when `remote_components` includes `ejs:github`; the add-on does set that when it has a runtime). Measured with the built add-on: with `lib/`, `yt_dlp.dependencies.yt_dlp_ejs` is truthy and `yt_dlp_ejs` is 0.9.0, matching yt-dlp's `vendor.VERSION`; without the `yt_dlp_ejs` symlink, `has_ejs` is false and `vendor.load_script("yt.solver.lib.js")` is `None` (while `yt.solver.core.js` is present). The link is what keeps the LIB script local instead of triggering a download. Happy to be pointed to a bundled `yt.solver.lib.js` if we missed one.

PR description updated accordingly.

Disclosure (automation/AI policy): this reply was prepared with the assistance of an LLM tool — Hermes Agent, primary model `deepseek-v4.1-flash` — and reviewed, verified and posted by me.
