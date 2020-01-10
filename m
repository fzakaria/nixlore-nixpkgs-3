From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Fri, 10 Jan 2020 15:35:45 +0000
Message-ID: <77347.rc365292254@nixpkgs.nixlore.dev>
In-Reply-To: <77347.patch.ef9a029700ba@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.patch.ef9a029700ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r365292254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.xml b/doc/builders/packages/urxvt.xml
> @@ -0,0 +1,90 @@
> [...]
> +   will be used automatically.
> +  </para>
> +
> +  <para>
> +   To get a list of all the plugins available, open the Nix REPL and run
> +   <programlisting>$ nix repl
> +:l &lt;nixpkgs&gt;
> +map (p: p.name) pkgs.rxvt-unicode.plugins

This is nice! Although I think it's worth mentioning that perhaps (not tested) shell completion (ZSH at least) may show the available plugins via `nix-env -iA nixpkgs.rxvt-unicode.plugins.<tab>`?
