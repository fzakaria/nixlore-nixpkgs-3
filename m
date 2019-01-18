From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improving integration of `nslcd`, PAM and `openldap`.
Date: Fri, 18 Jan 2019 04:12:59 +0000
Message-ID: <53762.rc248923483@nixpkgs.nixlore.dev>
In-Reply-To: <53762.rc247309250@nixpkgs.nixlore.dev>
References: <53762@nixpkgs.nixlore.dev> <53762.rc247309250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53762#discussion_r248923483
X-GitHub-Login: ju1m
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

I've put that `pam_deny` by precaution, since I've seen it a few line above in `auth required pam_deny.so` and in Debian's `/etc/pam.d/common-password` with the comment: "here's the fallback if no module succeeds". But Debian _seems_ to need that `pam_deny` because it is using some jumping over modules with `[success=N, …]` generated controls, cf. `pam.conf(5)`:
```
N (an unsigned integer)
    equivalent to ok with the side effect of jumping over the next N modules in the stack.
```
As far as I can test, appending `password required pam_deny.so` is not needed in current NixOS PAM config: both with or without it, giving a wrong LDAP password gives an authentication failure as expected; but I am no PAM expert.
