From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Sun, 28 Jul 2019 15:33:41 +0000
Message-ID: <65475.rc308006874@nixpkgs.nixlore.dev>
In-Reply-To: <65475.rc307989827@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.rc307989827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r308006874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4610,6 +4610,10 @@ in {
>  
>    seqdiag = callPackage ../development/python-modules/seqdiag { };
>  
> +  sequoia = callPackage ../tools/security/sequoia {

Thanks for the thorough review. I think I've fixed all of the issues, as for this one, I'm less sure.

As for the rest of the issues, the build takes about half an hour or so and it's very CPU intensive for my computer :( Please excuse me for taking the risk and not building it all the way to the end but I'm quiet certain it should work because I checked the environment in a `nix-shell` and the important environment variables `PYTHONPATH` and `LIBCLANG_PATH` have good values.
