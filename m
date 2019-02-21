From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Thu, 21 Feb 2019 11:44:44 +0000
Message-ID: <55792.rc258892515@nixpkgs.nixlore.dev>
In-Reply-To: <55792.rc257541895@nixpkgs.nixlore.dev>
References: <55792@nixpkgs.nixlore.dev> <55792.rc257541895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792#discussion_r258892515
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -354,7 +354,7 @@ let
>              || cfg.enableGnomeKeyring
>              || cfg.googleAuthenticator.enable
>              || cfg.duoSecurity.enable)) ''
> -              auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
> +              auth requisite pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth

I mostly did dig into the `account` module interface, less into the `auth` module interface.
So I'm not so sure about this either, and whether this might break other authentication modules (like pam_ldap).

Why is this so complicated in first place? Why do we call all pam modules two times? I wonder whether we might align with other distros do it here instead, they don't seem to load everything twice.

About avoiding to run duologin even when the password is wrong, pam writes the following for "required":

> If a 'required' module returns a status that is not 'success',
the operation will ultimately fail, but only after the modules below
it are invoked. This seems senseless at first glance I suppose, but
it serves the purpose of always acting the same way from the point
of view of the user trying to utilize the service. The net effect is
that it becomes impossible for a potential cracker to determine
which module caused the failure - and the less information a
malicious user has about your system, the better.

Which kinda makes sense too - so my suggestion would be to stick with keeping "auth required" for the scope of this PR, then as followup, cleanup the configuration duplication and add a early bailout switch for exiting before any 2FA, but after all primary authentication happened.
