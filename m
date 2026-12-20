From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Sun, 20 Dec 2026 11:29:57 +0000
Message-ID: <524904.rc4992721218@nixpkgs.nixlore.dev>
In-Reply-To: <524904.patch.77d32017d73f@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.patch.77d32017d73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r4992721218
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2675,7 +2675,7 @@ in
>  
>      security.wrappers = {
>        unix_chkpwd = {
> -        setuid = true;
> +        capabilities = "cap_dac_read_search,cap_audit_write=ep";

Sorry, but I don't feel competent to review this change.
