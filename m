From: "Ironship" <Ironship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordhunter: init at 1.1.6
Date: Tue, 15 Dec 2026 23:00:00 +0000
Message-ID: <543250.c7752688370@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250#issuecomment-7752688370
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215230000.exvKCqOAg-JRGiN5cJgzXrCkxtQdNJ95hJ36_sna1js@z>

Updated to 1.1.6, the latest stable upstream release (there is also a 1.2.0-rc.1 prerelease, but I kept this on the stable 1.1.6 as requested).

Only `version` and `hash` changed in `pkgs/by-name/wo/wordhunter/package.nix`. I extracted the 1.1.6 AppImage first to make sure the pieces the package rewrites did not change since 1.1.0:

- desktop entry is still `usr/share/applications/Word Hunter.desktop` with `Exec=word-hunter-rustified`
- AppStream metainfo is still `com.wordhunter.app.metainfo.xml`, still lists `<binary>word-hunter-rustified</binary>`, and its `launchable` already points at `com.wordhunter.app.desktop`
- icons are still shipped under `usr/share/icons`

**Verification** — built against current nixpkgs master (`769f2ab92`):
```
/nix/store/6lv06256w4sba8zqk697cm7l9zrli3w7-wordhunter-1.1.6
bin/wordhunter
Exec=wordhunter
<binary>wordhunter</binary>
<launchable type="desktop-id">com.wordhunter.app.desktop</launchable>
9 hicolor icons installed, no bundled Syncthing binary
```
`nixfmt --check` passes on the changed file. I also updated the PR title to `wordhunter: init at 1.1.6`.
