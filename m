From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 12 Dec 2018 14:09:51 +0000
Message-ID: <51566.rc241027155@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239503544@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239503544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r241027155
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -193,7 +202,8 @@ let
>        };
>  
>        makeHomeDir = mkOption {
> -        default = false;
> +        # this needs to be enabled if GoogleOSLogin is enabled
> +        default = config.security.pam.enableGoogleOSLogin;

This was changed.

Setting `security.googleOsLogin.enable` to true will now set
```
security.pam.services.sshd.makeHomeDir = true
security.pam.services.sshd.googleOsLoginAccountVerification = true
```

And we'll add a trigger for setting `googleOsLoginAuthentication`. This removes some oslogin specific cruft from the PAM module itself, and only configures oslogin pam for sshd.
