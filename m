From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Sat, 01 Jun 2019 00:07:02 +0000
Message-ID: <62153.rc289581922@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc289578667@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc289578667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289581922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -162,6 +162,18 @@
>        which is linked to <literal>fr-toutesvariantes.{aff,dic}</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The package <literal>avahi</literal> is now built using the well-known
> +     location <literal>/etc/avahi/services</literal> for looking up service

Perhaps there should be emphasis on what actually changed, which was before it looked up service definitions from within the nix store and now looks things up properly at that location. It's now configurable to the user.
