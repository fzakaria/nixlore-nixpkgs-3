From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/deepin: use only one module for deepin services
Date: Fri, 03 May 2019 04:15:27 +0000
Message-ID: <59943.rc280660233@nixpkgs.nixlore.dev>
In-Reply-To: <59943.rc278122399@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev> <59943.rc278122399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943#discussion_r280660233
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
> @@ -0,0 +1,101 @@
> [...]
> +      users.users.deepin-daemon = {
> +        description = "Deepin daemon user";
> +        group = "deepin-daemon";
> +        isSystemUser = true;
> +      };
> +
> +      security.pam.services.deepin-auth-keyboard.text = ''
> +        # original at ${pkgs.deepin.dde-daemon}/etc/pam.d/deepin-auth-keyboard

`pam-configs` are used for [pam-auth-update](https://manpages.ubuntu.com/manpages/disco/man8/pam-auth-update.8.html)

> is  a  utility that permits configuring the central authentication policy
       for the system using pre-defined profiles as supplied by PAM  module  packages.   Profiles
       shipped  in  the  /usr/share/pam-configs/  directory specify the modules, with options, to
       enable; the preferred ordering with respect to  other  profiles;  and  whether  a  profile
       should  be  enabled by default.  Packages providing PAM modules register their profiles at
       install time by calling pam-auth-update --package.

Obviously something that would have just worked as expected for debian based distros, but very useless here. 

I guess it would end up like this for use in [`modules/security/pam.nix`](https://github.com/NixOS/nixpkgs/blob/4616b4ec85cd1779cda1dc8519288aebb1c4011d/nixos/modules/security/pam.nix)
```
auth [success=end default=ignore] pam_exec.so quiet seteuid expose_authtok ${deepin.dde-daemon}/lib/deepin-daemon/dde-authority-pam
