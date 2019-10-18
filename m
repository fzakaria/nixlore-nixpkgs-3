From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 11:13:46 +0000
Message-ID: <71291.rc336439588@nixpkgs.nixlore.dev>
In-Reply-To: <71291.patch.071d181e0a36@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.patch.071d181e0a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r336439588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "1yxfznd78zkg2f657v520zj5w4dvq5n594d0kpm4lra8xnpg4zcv";
> +    sha256 = "17azqlb1xsnh9p0m75apb19j7pramgj00cf5k6fwzz2zqz0x0hpp";
>    };
> 
>    postPatch = ''
> -    # drop upper bound of acme requirement
> -    sed -ri "s/'(acme>=[^,]+),<[^']+'/'\1'/" setup.py
> +    # drop acme bounds

Should not we update (certbot) as https://github.com/NixOS/nixpkgs/pull/62283? Upstream must have bumped the lower bound for a reason.
