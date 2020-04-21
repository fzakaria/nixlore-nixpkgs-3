From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:31:08 +0000
Message-ID: <76645.rc412505839@nixpkgs.nixlore.dev>
In-Reply-To: <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412505839
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -585,6 +585,12 @@ in
>      stdenv = clangStdenv;
>    };
>  
> +  aflplusplus = callPackage ../tools/security/aflplusplus {
> +    stdenv = clangStdenv;
> +    python = python37;

Why pin to 3.7? Is there a reason for that?
