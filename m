From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sun, 12 Aug 2018 03:20:05 +0000
Message-ID: <44896.rc209442214@nixpkgs.nixlore.dev>
In-Reply-To: <44896.rc209431752@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev> <44896.rc209431752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#discussion_r209442214
X-GitHub-Login: cdepillabout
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

Just a quick follow up, in the original issue, someone said that the license situation in nixpkgs would be much better if it worked like in Gentoo, where you could directly specify a list of licenses you accept.

This would all the end-user to, for instance, accept the PUEL and not accept the Elastic License.

I think this would probably be a better design, but unfortunately nixpkgs is not set up that way.  Currently setting `allowUnfree = true` implies acceptance of all the unfree licenses.  I think that the PUEL should also be accepted by setting `allowUnfree = true`, just like all the other unfree licenses.

Ideally, at some point in time, it would be changed to the more granular approach of Gentoo.
