From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Tue, 02 Oct 2018 09:54:43 +0000
Message-ID: <47608.c426216550@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-426216550
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp that script isn't very good. What you want probably is the following:
- clone nixos/nixpkgs-channels the branch you like most
- cd there
- run `./pkgs/applications/networking/instant-messengers/zoom-us/update.sh`. This will update zoom source version
- then run `nix-env -if . -A zoom-us` to build and install it

Maybe you can try and wrap that into script?
