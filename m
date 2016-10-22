From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sat, 22 Oct 2016 09:51:46 +0000
Message-ID: <19392.rc84573984@nixpkgs.nixlore.dev>
In-Reply-To: <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r84573984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6081,6 +6081,11 @@ in
>  
>    hyenae = callPackage ../tools/networking/hyenae { };
>  
> +  hylafaxp = callPackage ../servers/hylafaxp {
> +    pam = null;
> +    openldap = null;

well, if those dependencies are never used in `hylafax`, could we not drop them?
