From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 23:44:16 +0000
Message-ID: <63773.rc314963034@nixpkgs.nixlore.dev>
In-Reply-To: <63773.rc314962613@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.rc314962613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/installation-device.xml b/nixos/doc/manual/configuration/profiles/installation-device.xml
> @@ -6,33 +6,31 @@
> [...]
>   <para>
> -  Provides a basic configuration for installation devices like CDs. This means
> -  enabling hardware scans, using the <link linkend="sec-profile-clone-config">
> -  Clone Config profile</link> to guarantee
> -  <filename>/etc/nixos/configuration.nix</filename> exists (for
> -  <command>nixos-rebuild</command> to work), a copy of the Nixpkgs channel
> -  snapshot used to create the install media.
> +  Provides a basic configuration for installation devices like CDs.

Haha yes, the code is also in the `nixos/modules/installer/cd-dvd/` subfolder (and contains `sd-image` and `system-tarball` too) - But I guess cleaning this up should be out of scope for this PR at least.
