From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sat, 11 Aug 2018 16:52:52 +0000
Message-ID: <44896.rc209431752@nixpkgs.nixlore.dev>
In-Reply-To: <44896.patch.56ad359d93ca@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev> <44896.patch.56ad359d93ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#discussion_r209431752
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -28,7 +29,16 @@ in
> [...]
> +    enableExtensionPack = mkEnableOption "VirtualBox extension pack" // {
> +      description = ''
> +        Whether to install the Oracle Extension Pack for VirtualBox.
> +
> +        <important><para>
> +          You must set <literal>nixpkgs.config.allowUnfree = true</literal> in
> +          order to use this.  This requires you accept the VirtualBox PUEL.
> +        </para></important>

How is the license being accepted? It seems like it's possible to  set `config.allowUnfree = true` without having read the license. It's a blanked agreement to all unfree licenses. Usually EULA require an explicit approval (which is questionable, but that's what is happening).
