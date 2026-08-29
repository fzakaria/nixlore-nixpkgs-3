From: "Ironship" <Ironship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordhunter: init at 1.1.6
Date: Sat, 29 Aug 2026 18:04:47 +0000
Message-ID: <543250.c5464006598@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250#issuecomment-5464006598
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829180447.51gHtUxQqG50Q5j1B6VxM5aIDR0rvuQoT9whJ5P4bv0@z>

Rebased onto the current release and taken out of draft.

**What changed since this PR was opened at 1.0.6**

- `1.0.6` -> `1.1.0`, with the AppImage hash for the published release asset.
- Dropped the Syncthing handling entirely. Word Hunter stopped bundling a
  Syncthing binary after 1.0.6, so `postExtract`'s `rm "$out/usr/bin/syncthing"`
  now fails outright, and the `syncthing` input, `extraPkgs`, `profile` and the
  related `passthru` entries no longer describe anything the package does.
- Dropped the AppStream `launchable` rewrite. The bundled metainfo has pointed
  at `com.wordhunter.app.desktop` since 1.0.7, so that `--replace-fail` matched
  nothing and failed the build. The `<binary>` rewrite below it is still needed
  and is kept.

**Verification**

Built locally against nixpkgs `2ed212fb5baa53d54fe7b4d50364ef9ab28c71c7`:
```
/nix/store/zy58hv2wnrp50frrfwl4pgyxspvfyvlm-wordhunter-1.1.0
bin/wordhunter
Exec=wordhunter
<binary>wordhunter</binary>
<launchable type="desktop-id">com.wordhunter.app.desktop</launchable>
6 hicolor icons installed, no Syncthing references in the output
```
