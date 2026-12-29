From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-desktop: (linux) init at 7.49.0
Date: Tue, 29 Dec 2026 08:49:16 +0000
Message-ID: <606855.c8179970120@nixpkgs.nixlore.dev>
In-Reply-To: <606855@nixpkgs.nixlore.dev>
References: <606855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606855#issuecomment-8179970120
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229084916.ylIuMyzUQtDy7HnyxXtEY8l94qKeeFk8rGzEaVcNn6U@z>

Thanks for catching this and for the precise diagnosis! @petrzjunior 

Instead of renaming the `.desktop` file, I set `"desktopName": "com.notion.app.desktop.notion.desktop"` in `app.asar`'s `package.json` (via `asar` + `jq` in `installPhase`), keeping the shipped desktop entry and icon names unchanged.

I checked with Notion's Linux/Flathub maintainer in `https://github.com/flathub/com.notion.app.desktop.notion/issues/2`, and @jasonbot confirmed that upstream will ship this exact `desktopName` in an upcoming release. Following his advice to choose whatever causes the least maintenance, aligning with upstream now avoids renaming churn for users (taskbar pins, `mimeapps.list`) later, and we can simply drop the temporary `asar`/`jq` step once the official fix lands.

I verified locally under `xvfb-run` that `notion://` links now register properly and reach the running instance. If you have a moment, could you give it another try with `nix run` on KDE Wayland? Thanks again!
