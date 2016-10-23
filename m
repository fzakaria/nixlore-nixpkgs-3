From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 23 Oct 2016 07:54:43 +0000
Message-ID: <19392.rc84591749@nixpkgs.nixlore.dev>
In-Reply-To: <19392.rc84573984@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.rc84573984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r84591749
X-GitHub-Login: RamKromberg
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

Since ldap and pam aren't useful to me I nulled them out.

But, a more enterprise-centric person might want to look at the module for hfaxd's inetd support that's likely to go with pam. Similarly, ldap...
