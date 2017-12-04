From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init Centos 7.4 vmTools diskImage
Date: Mon, 04 Dec 2017 19:21:39 +0000
Message-ID: <32278.rc154748673@nixpkgs.nixlore.dev>
In-Reply-To: <32278.rc154529795@nixpkgs.nixlore.dev>
References: <32278@nixpkgs.nixlore.dev> <32278.rc154529795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32278#discussion_r154748673
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1322,6 +1322,19 @@ rec {
> [...]
>        packages = commonCentOSPackages ++ [ "procps-ng" ];
>      };
> +
> +    centos74x86_64 = rec {
> +      name = "centos-7.4-x86_64";
> +      fullName = "CentOS 7.4 (x86_64)";
> +      # N.B. Switch to vault.centos.org when the next release comes out
> +      urlPrefix = http://mirror.centos.org/centos-7/7.4.1708/os/x86_64;

I actually made this change as well during the weekend. 

I think it is fine to keep this url because a) its the only option currently and b) urls sometimes simply break and need to be replaced. We do not and can not expects resources to be forever available.
