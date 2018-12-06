From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:43:09 +0000
Message-ID: <51566.rc239501557@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.c6de45c0d798@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.c6de45c0d798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239501557
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
> @@ -0,0 +1,63 @@
> [...]
> +  config = mkIf cfg.enable {
> +    security.pam.enableGoogleOSLogin = true;
> +
> +    security.sudo.extraConfig = ''
> +      #includedir /run/google-sudoers.d
> +    '';
> +    systemd.tmpfiles.rules = [
> +      "d /run/google-sudoers.d 660 root root -"

The `-` for age means systemd will create the directory with mentioned permissions and ownership, but not automatically clean up anything.

I moved that from `/var/google-sudoers.d` (and patched `pam_module/pam_oslogin_admin.cc`), as that location seemed much more suitable for runtime files.

`pam_oslogin_admin.cc` has code to clean up existing files if admin status is revoked, it's just a more meaningful location (and cleans up expired users on a reboot)
