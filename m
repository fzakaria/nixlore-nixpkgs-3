From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gsmartcontrol and ario collide
Date: Wed, 28 Mar 2018 20:18:00 +0000
Message-ID: <37981.c377021933@nixpkgs.nixlore.dev>
In-Reply-To: <37981@nixpkgs.nixlore.dev>
References: <37981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37981#issuecomment-377021933
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens when build scripts run ```gtk-update-icon-cache``` automatically. We never want this to happen in Nixpkgs because the cache will break immutability. Probably need a setup-hook to remove this automatically (```/share/icons/hicolor/icon-theme.cache``` should be provided by ```system-path.nix``` for you).
