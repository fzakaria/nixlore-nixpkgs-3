From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improving integration of `nslcd`, PAM and `openldap`.
Date: Sat, 12 Jan 2019 10:42:47 +0000
Message-ID: <53762.rc247309250@nixpkgs.nixlore.dev>
In-Reply-To: <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
References: <53762@nixpkgs.nixlore.dev> <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53762#discussion_r247309250
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -331,17 +331,29 @@
> [...]
> +     The <literal>pam_unix</literal> password module is now loaded with its
> +     control field set to <literal>sufficient</literal> instead of
> +     <literal>required</literal>, so that password managed only
> +     by later PAM password modules are being executed.
> +     Previously, for example, changing an LDAP account's password through PAM
> +     was not possible: the whole password module verification
> +     was exited prematurely by <literal>pam_unix</literal>,
> +     preventing <literal>pam_ldap</literal> to manage the password as it should.

We should also mention that (and why) we load `password required pam_deny.so` at the end.
