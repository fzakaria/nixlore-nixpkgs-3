From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam: make pam_unix.so required, not sufficient
Date: Fri, 21 Dec 2018 17:12:57 +0000
Message-ID: <52488.rc243640455@nixpkgs.nixlore.dev>
In-Reply-To: <52488.rc243635812@nixpkgs.nixlore.dev>
References: <52488@nixpkgs.nixlore.dev> <52488.rc243635812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52488#discussion_r243640455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -318,6 +318,22 @@
> [...]
> +     Previously, the whole account module verification was exited prematurely
> +     in case a nss module provided the account name to
> +     <literal>pam_unix</literal>.
> +     The LDAP and SSSD NixOS modules already add their NSS modules when
> +     enabled. In case your setup breaks due to some later pam account module
> +     previosuly shadowed, or failing NSS lookups, please file a bug. You can
> +     get back the old behaviour by manually setting
> +     <literal><![CDATA[security.pam.services.<name?>.text]]></literal>.

As explained in the PR and commit messages, I don't expect this to break things , and if it does, we should fix it.
