From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:49:57 +0000
Message-ID: <36903.c372638977@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372638977
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Oh, you're right. `--option sandbox false` doesn't really turn off sandboxing (at least in multiuser environment when ran not by root). I've turned off sandbox in `configure.nix` and after `nixos-rebuild switch` problem is gone. So basically this issue is about https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-371653091.
