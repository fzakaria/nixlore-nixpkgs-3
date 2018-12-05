From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: will not run OpenRA mods, due to it failing to detect Mono, even when installed
Date: Wed, 05 Dec 2018 09:07:30 +0000
Message-ID: <51555.c444411680@nixpkgs.nixlore.dev>
In-Reply-To: <51555@nixpkgs.nixlore.dev>
References: <51555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51555#issuecomment-444411680
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appimage-run doesn't use your system environment, you need to add mono to appimage-runs environment: 

```nix
# Something like this
appimage-run.override { extraPkgs = p: with p; [ mono ]; }
```
