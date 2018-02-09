From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pam option to enable Google Authenticator
Date: Fri, 09 Feb 2018 15:54:29 +0000
Message-ID: <34728.rc167266294@nixpkgs.nixlore.dev>
In-Reply-To: <34728.rc167163823@nixpkgs.nixlore.dev>
References: <34728@nixpkgs.nixlore.dev> <34728.rc167163823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34728#discussion_r167266294
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -46,6 +46,16 @@ let
>          '';
>        };
>  
> +      google2FA = mkOption {

Considering that there are [other config settings](https://github.com/google/google-authenticator-libpam/blob/master/README.md#module-options) that we might want to support later, it might make sense to "namespace" the config option like so:
```
google2FA = {
  enable = mkOption {
    default = false;
    type = types.bool;
    description = ''
      If set, users with enabled Google Authenticator (created
      <filename>~/.google_authenticator</filename>) will be required
      to provide Google Authenticator token to log in.
    '';
  };
};
```
