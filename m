From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Mon, 14 Aug 2017 20:37:12 +0000
Message-ID: <28228.rc133054678@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r133054678
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -17,42 +17,55 @@ if multiple layers override the same package.</para>
> [...]
> +<para>If the path is a directory, then we take the set of children of the directory and order it
> +lexicographically. Then we attempt to extract an overlay from each by:
> +<orderedlist>
> +  <listitem>
> +    <para>Importing the file, if it is a <literal>.nix</literal> file.</para>
> +  </listitem>
> +  <listitem>
> +    <para>Importing a newsted <filename>default.nix</filename> file, if it is a directory.</para>

nit: s/newsted/nested/, I would prefer "top-level", as we are not recursively looking for a nested file named default.nix.
