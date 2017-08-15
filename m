From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Tue, 15 Aug 2017 19:50:46 +0000
Message-ID: <28228.rc133285659@nixpkgs.nixlore.dev>
In-Reply-To: <28228.rc133054193@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.rc133054193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r133285659
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -17,42 +17,55 @@ if multiple layers override the same package.</para>
> [...]
> 
> -<para>For the second and third options, overlays are extracted from the given directory as files,
> -directories containing a <filename>default.nix</filename>, or symlinks to one of those.</para>
> +<para>If the path is a file, then the file is imported as a Nix expression and used as the list of
> +overlays.</para>
> +
> +<para>If the path is a directory, then we take the set of children of the directory and order it
> +lexicographically. Then we attempt to extract an overlay from each by:

I'm going to keep the "attempt", since we ignore cases that can't be interpreted in this way.
