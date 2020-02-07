From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hledger-web service/ module
Date: Fri, 07 Feb 2020 10:58:00 +0000
Message-ID: <78096.rc376332921@nixpkgs.nixlore.dev>
In-Reply-To: <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
References: <78096@nixpkgs.nixlore.dev> <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78096#discussion_r376332921
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -0,0 +1,77 @@
> [...]
> +        Input journal file.
> +      '';
> +    };
> +    
> +    baseUrl = mkOption {
> +      type = with types; nullOr str;
> +      default = null;
> +      example = "hledger.org";

How about using `example.org` here? It's probably not a good idea to show a host name here that really exists. Furthermore, I am confused because the documentation calls this an "URL" yet what the example shows is not an URL but a host name.
