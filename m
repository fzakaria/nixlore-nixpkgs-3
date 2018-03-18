From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Sun, 18 Mar 2018 11:03:03 +0000
Message-ID: <37082.rc175285085@nixpkgs.nixlore.dev>
In-Reply-To: <37082.patch.0a2a42f4ac1f@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev> <37082.patch.0a2a42f4ac1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082#discussion_r175285085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8922,10 +8934,15 @@ with pkgs;
> [...]
> +    installLocales = config.glibc.locales or false;
> +    shPackage = bash;
> +  };
>    glibc_2_27 = callPackage ../development/libraries/glibc/2.27.nix {
>      installLocales = config.glibc.locales or false;
>    };
>    glibc = if hostPlatform.isRiscV then glibc_2_27 else glibc_2_26;
> +  glibc_bash = glibc_2_26_bash;

@shlevy why not making this the default glibc then?
