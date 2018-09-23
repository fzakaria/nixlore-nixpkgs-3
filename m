From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Deprecate `overrideScope` in lieu of `overrideScope'` taking arguments in the conventional order
Date: Sun, 23 Sep 2018 18:36:27 +0000
Message-ID: <47238.rc219707478@nixpkgs.nixlore.dev>
In-Reply-To: <47238@nixpkgs.nixlore.dev>
References: <47238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47238#discussion_r219707478
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -247,6 +247,28 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +     <varname>makeScope</varname> today include
> +     <varname>emacsPackagesNg</varname>, <varname>q5*</varname>, and most
> +     desktop enironments' package sets such as <varname>gnome3</varname>, KDE
> +     and <varname>plasma5</varname>, <varname>xfce4-13</varname>, and
> +     <varname>deepin</varname>. If you use any of these package sets and
> +     experience problems, please check your local configuration for any
> +     overrides / overlays and make sure they are now in the conventional
> +     <literal>self: super: { … }</literal> form.

Line breaks look good!

This buries the most important user-facing change under quite a lot of technical bits that aren't relevant to the user trying to fix their system. Ideally we'd swap it: call out exactly who is impacted in the first few words, then how to fix it, then the technical why details.
