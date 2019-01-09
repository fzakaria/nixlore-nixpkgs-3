From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Wed, 09 Jan 2019 11:45:57 +0000
Message-ID: <46792.rc246352856@nixpkgs.nixlore.dev>
In-Reply-To: <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r246352856
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -338,7 +338,7 @@ let
>            auth required pam_deny.so
>  
>            # Password management.
> -          password requisite pam_unix.so nullok sha512
> +          password sufficient pam_unix.so nullok sha512

can you add a line or two below my release notes about `pam_unix` in `nixos/doc/manual/release-notes/rl-1903.xml`, explaining the change?
