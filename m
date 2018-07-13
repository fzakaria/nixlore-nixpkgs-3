From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Fri, 13 Jul 2018 09:14:35 +0000
Message-ID: <42610.rc202291297@nixpkgs.nixlore.dev>
In-Reply-To: <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r202291297
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -76,6 +76,12 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
>    </para>
> 
>    <itemizedlist>
> +   <listitem>
> +    <para>
> +     The installer is no longer running the graphical session as root.
> +     To gain root privileges in the graphical session use <literal>sudo</literal> without a password.

This should probably be mentioned in the installation section of the manual as well.

Also, it probably should be `sudo -i`.
