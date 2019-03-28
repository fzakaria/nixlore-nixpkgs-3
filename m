From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: set proper User= and Group= for nslcd service
Date: Thu, 28 Mar 2019 12:08:03 +0000
Message-ID: <58419.rc269970098@nixpkgs.nixlore.dev>
In-Reply-To: <58419.rc269952140@nixpkgs.nixlore.dev>
References: <58419@nixpkgs.nixlore.dev> <58419.rc269952140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58419#discussion_r269970098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ldap.nix b/nixos/tests/ldap.nix
> @@ -28,17 +28,16 @@ let
>        users.ldap.daemon = {
>          enable = useDaemon;
>          rootpwmoddn = "cn=admin,${dbSuffix}";
> -        rootpwmodpw = "/etc/nslcd.rootpwmodpw";
> +        rootpwmodpwFile = "/etc/nslcd.rootpwmodpw";
>        };
> -      # NOTE: password stored in clear in Nix's store, but this is a test.

yes, but this NOTE wasn't next to the password file being written, and the same NOTE exists a bit further down too.

I moved the `environment.etc."nslcd.rootpwmodpw".source =` below `environment.etc."ldap/bind.password".source`, and kept only one NOTE.
