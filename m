From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] kernel doc: explain how to configure custom kernel
Date: Tue, 15 May 2018 09:40:18 +0000
Message-ID: <29944.rc188225220@nixpkgs.nixlore.dev>
In-Reply-To: <29944.patch.118af76cffeb@nixpkgs.nixlore.dev>
References: <29944@nixpkgs.nixlore.dev> <29944.patch.118af76cffeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29944#discussion_r188225220
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
> @@ -66,6 +66,58 @@ nixpkgs.config.packageOverrides = pkgs:
> [...]
> +  <screen><![CDATA[
> +      nix-shell -E 'with import <nixpkgs> {}; kernelToOverride.overrideAttrs (o: {nativeBuildInputs=o.nativeBuildInputs ++ [ pkgconfig ncurses ];})'
> +  ]]></screen>
> +
> +
> +  or you can let nixpkgs generate the configuration.
> +  Nixpkgs generates it via answering the interactive kernel utility <command>make config</command>.
> +  The answers depend on parameters passed to pkgs/os-specific/linux/kernel/generic.nix

`<filename>pkgs/os-specific/linux/kernel/generic.nix</filename>`
