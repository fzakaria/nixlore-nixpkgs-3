From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Mon, 10 Feb 2020 14:22:23 +0000
Message-ID: <77347.rc377091179@nixpkgs.nixlore.dev>
In-Reply-To: <77347.rc365295310@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.rc365295310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r377091179
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.xml b/doc/builders/packages/urxvt.xml
> @@ -0,0 +1,90 @@
> [...]
> +  <para>
> +   If the plugin is itself a perl package that needs to be imported from
> +   other plugins or scripts, add the following passthrough:
> +   <programlisting>passthru.perlPackages = [ "self" ];
> +</programlisting>
> +   This will make the urxvt wrapper pick up the dependency and set up the perl
> +   path accordingly.
> +  </para>

If you mean documenting dependecies of the user, I don't think there will be any need: with this method users don't have to worry about them. All a package author has to do is to specify the the dependencies like in any other derivation (buildInputs, patching shebangs, whatever..). The only special case I can think of is urxvt-bidi, which requires setting a special value in the .passthru to signal it depends on the perl module it self provides.
