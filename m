From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixxx 2.2.2 does not render properly in wayland
Date: Sat, 23 Nov 2019 19:33:15 +0000
Message-ID: <73931.c557826411@nixpkgs.nixlore.dev>
In-Reply-To: <73931@nixpkgs.nixlore.dev>
References: <73931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73931#issuecomment-557826411
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution to this problem (in my `configuration.nix`) is:

```
(
   pkgs.writeScriptBin "mixxx" ''
     #!${pkgs.stdenv.shell}
     export QT_QPA_PLATFORM=xcb
     ${unstable.mixxx}/bin/mixxx "$@"
   ''
)
```
