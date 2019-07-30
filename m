From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 22:51:56 +0000
Message-ID: <63863.rc308976988@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc308830027@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc308830027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308976988
X-GitHub-Login: gazally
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

@kalbasit I think this is a question for you.

I put those flags in `ldflags` to make it match what [yggdrasil's build script](https://github.com/yggdrasil-network/yggdrasil-go/blob/master/build) does.   I'm also a go build system newbie so I don't know if the way they have set up their build is unusual or not.
