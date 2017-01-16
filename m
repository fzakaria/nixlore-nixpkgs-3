From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Mon, 16 Jan 2017 10:58:14 +0000
Message-ID: <21243.rc96204706@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96204706
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -96,6 +98,32 @@ following incompatible changes:</para>
> [...]
> +    pkgs.overridePackages (self: super: ...)
> +</programlisting>
> +
> +    should be replaced by:
> +
> +<programlisting>
> +  let
> +    pkgs = import &lt;nixpkgs&gt; {}; in

just noticed a double `in` (see next line) - @nbp if you have direct push permissions maybe a quick fix? Otherwise I'll try to mop it up with some other change.
