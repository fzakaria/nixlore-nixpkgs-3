From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Mon, 14 Aug 2017 20:30:09 +0000
Message-ID: <28228.rc133053021@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r133053021
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -17,42 +17,55 @@ if multiple layers override the same package.</para>
> [...]
> -    non-NixOS operations (e.g. <literal>nix-env</literal>), which are looked up independently.</para>
> -  </listitem>
> +<orderedlist>
> 
>    <listitem>
> -    <para>Otherwise, if the Nix path entry <literal>&lt;nixpkgs-overlays></literal> exists and is a
> -    directory, then the result is the set of overlays found in that directory, ordered lexicographically.</para>
> +    <para>First, if the Nix path entry <literal>&lt;nixpkgs-overlays></literal> exists, then it is used.</para>

nit: `Firstly` then `First`.  and having an ordered list with only 2 items.  I think it makes more sense to have all 3 cases under the same ordered list.
