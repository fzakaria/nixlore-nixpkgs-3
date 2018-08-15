From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Wed, 15 Aug 2018 14:02:19 +0000
Message-ID: <44896.rc210278290@nixpkgs.nixlore.dev>
In-Reply-To: <44896.rc209431752@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev> <44896.rc209431752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#discussion_r210278290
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

Okay so this is complementary. `pkgs/stdenv/generic/check-meta.nix` there is a `allowUnfreePredicate` that would allow to build a list of authorized licenses.

I think the issue is around the notion of explicit consent, a user should not be able to use software on which he hasn't agreed on the license. `allowUnfree = true` is quite a low bar to say "Yes I have read and understand all the unfree license and I agree with all of them".

But like you say the mechanism is like that currently, it's independent and shouldn't hold back this PR.
