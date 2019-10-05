From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Sat, 05 Oct 2019 13:24:21 +0000
Message-ID: <70137.rc331746615@nixpkgs.nixlore.dev>
In-Reply-To: <70137.patch.d8b9742deb39@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev> <70137.patch.d8b9742deb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#discussion_r331746615
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -75,13 +70,20 @@ in
> [...]
>                map (suffix: "${profile}${suffix}") suffixes
>              )
>            );
>  
> +        # We're trying to use the same syntax for PAM variables and env variables.
> +        # That means we need to map the env variables that people might use to their
> +        # equivalent PAM variable.
> +        # Note: PAM_USER is a PAM_ITEM, HOME is an environment variable, they have

So actually '@{HOME}` is special, and there are important reasons for preferring it which are outlined in `man pam_env.conf`:

> (Possibly non-existent) environment variables may be used in values using the ${string} syntax and (possibly non-existent)
> PAM_ITEMs as well as HOME and SHELL may be used in values using the @{string} syntax. Both the $ and @ characters can be
> backslash escaped to be used as literal values values can be delimited with "", escaped " not supported. Note that many
> environment variables that you would like to use may not be set by the time the module is called. For example, ${HOME} is
> used below several times, but many PAM applications don't make it available by the time you need it. The special variables
> @{HOME} and @{SHELL} are expanded to the values for the user from his passwd entry.

I remember running into problems when using $HOME instead of @{HOME} (as the quoted bit above says, HOME often isn't set by the time it's needed) but bouncing through commit logs on various machines I'm not finding evidence of such a (mis-)adventure.  It may have been related to sshd/sudo, but regardless I am inclined to suggest we continue to prefer @{HOME} in pam-processed bits.  That said I'm still sorting through this and similar recent changes and don't quite have it all in my head just yet :).
