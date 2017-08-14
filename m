From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Mon, 14 Aug 2017 20:27:23 +0000
Message-ID: <28228.rc133052423@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r133052423
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -17,42 +17,55 @@ if multiple layers override the same package.</para>
> [...]
> +then that is used. This can be passed explicitly when importing nipxkgs, for example
> +<literal>import &lt;nixpkgs> { overlays = [ overlay1 overlay2 ] }</literal>.</para>
> 
> -  <listitem>
> -    <para>First, if an <varname>overlays</varname> argument to the nixpkgs function itself is given,
> -    then that is used. This can be passed explicitly when importing nipxkgs, for example
> -    <literal>import &lt;nixpkgs> { overlays = [ overlay1 overlay2 ] }</literal>.</para>
> +<para>If the overlays argument is not provided explicitly, we look for overlays in a path. The path

nit: `the <varname>overlays</varname> argument`
