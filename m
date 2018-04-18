From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Wed, 18 Apr 2018 18:50:28 +0000
Message-ID: <38941.c382491087@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-382491087
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT first broken build is from prior to this change - https://hydra.nixos.org/build/72807800 I would expect that failure to be more related to the change of order in which the hardening flag are injected. Could be wrong though, also not sure what's the proper way to fix it :-( (patching GHC to drop -Wno-format for that file does produce a working build with no compilation warnings / errors).

**EDIT:** to elaborate - IIUC prior to https://github.com/NixOS/nixpkgs/commit/0884027ef56c0e7cac94e1c0a42c2a1610c8ef5c `gcc -Wno-format` would expand to `gcc -Wno-format -Wformat -Wformat-security` so `-Wno-format` would be effectively ignored because of order of the flags. After that commit it ends up being `gcc -Wformat -Wformat-security -Wno-format` and it blows up as per the error from the previous comment. And for reference here's the needed GHC change https://github.com/pbogdan/ghc/commit/e818a8e947b9c6df18c0b0b5ae0e4a77da730271 if no other solution can be found.
