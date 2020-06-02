From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:09:43 +0000
Message-ID: <88767.rc433552540@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.217ff74017db@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.217ff74017db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433552540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # https://source.puri.sm/Librem5/phosh/-/issues/303
> +    security.pam.services.phosh = {
> +      text = ''
> +        auth    requisite       pam_nologin.so
> +        auth    required        pam_succeed_if.so user != root quiet_success
> +        auth    required        pam_securetty.so
> +        auth    requisite       pam_nologin.so
> +        auth    optional        ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so

This is an alias

```suggestion
        auth    optional        ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so
```

but hopefully, it would be handled by

```
security.pam.services.phosh.enableGnomeKeyring = true;
```
