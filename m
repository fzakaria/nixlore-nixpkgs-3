From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 05 Aug 2026 08:29:37 +0000
Message-ID: <524904.rc3719095249@nixpkgs.nixlore.dev>
In-Reply-To: <524904.patch.77d32017d73f@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.patch.77d32017d73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r3719095249
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260805082937.yLsK1_f73cN8xlOyF-PyrUZs9VNqlNgNNeuIUbcpIAE@z>

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2551,7 +2551,7 @@ in
>  
>      security.wrappers = {
>        unix_chkpwd = {
> -        setuid = true;
> +        capabilities = "cap_dac_read_search,cap_audit_write=ep";
>          owner = "root";
>          group = "root";

unix_chkpwd(8) is recommending setgid shadow, but this seem to work.
I'm not an expert on PAM and I don't know of a reliable way to test this, though: I've tried running some `nixosTests.user-*` and they're passing even with no capabilities nor setuid/setgid.
