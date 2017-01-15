From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 14:22:33 +0000
Message-ID: <21243.rc96138945@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96124857@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96124857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96138945
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +symbolic links to Nix expressions.
> +
> +  </listitem>
> +
> +</orderedlist>
> +</para>
> +
> +<para>For the second and third option, the directory contains either

I added the following paragraph right after to describe the ordering of overlays, which has an impact both when providing a list of `overlays` as arguments of Nixpkgs, or when using a directory.

`The order of the overlay layers can influence the recipe of packages if two layers override
the same recipe. In the case where overlays are loaded from a directory, these are loaded in
alphabetical order.`
