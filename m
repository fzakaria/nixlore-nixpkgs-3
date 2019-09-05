From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Thu, 05 Sep 2019 12:45:12 +0000
Message-ID: <67942.rc321236119@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc320887395@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc320887395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r321236119
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -18,25 +23,63 @@ in
> [...]
> 
> -    system.build.pamEnvironment = pkgs.writeText "pam-environment"
> -       ''
> -         ${concatStringsSep "\n" (
> -           (mapAttrsToList (n: v: ''${n}="${concatStringsSep ":" v}"'')
> -             (zipAttrsWith (const concatLists) ([ (mapAttrs (n: v: [ v ]) cfg.sessionVariables) ]))))}
> -       '';
> +    environment.sessionVariables =

With the existing `environment.variables` and `environment.profileRelativeEnvVars` the former is always first. Indeed the code never injects the entries generated from `environment.profileRelativeEnvVars` into `environment.variables`.

I actually did the same here before but changed to this method since I figured it was a bit more elegant. Might be safer to revert this change and use the same setup as for `environment.profileRelativeEnvVars`.
