From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 16:49:10 +0000
Message-ID: <63863.rc308830027@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308830027
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  subPackages = [ "cmd/yggdrasil" "cmd/yggdrasilctl" ];
> +
> +  buildFlagsArray = ''
> +     -ldflags=
> +         -X github.com/yggdrasil-network/yggdrasil-go/src/yggdrasil.buildVersion=${version}
> +         -X github.com/yggdrasil-network/yggdrasil-go/src/yggdrasil.buildName=${pname}
> +         -s -w

(I know nothing about the go build system but) Should these flags be something included in `buildGoModule` instead? nixpkgs typically produces stripped binaries (excluding the `dontStrip` and `keepDebugInfo` opt-outs) so unless those flags tend to cause widespread problems it may be worth just doing this for all go packages.
