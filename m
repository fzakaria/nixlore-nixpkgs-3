From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Tue, 17 Jan 2017 21:25:45 +0000
Message-ID: <21243.rc96514127@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96204706@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96204706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96514127
X-GitHub-Login: nbp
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

This is fixed as part of commit 0214d94. Thanks!
