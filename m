From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Mon, 27 Jul 2020 19:53:03 +0000
Message-ID: <76794.rc461131364@nixpkgs.nixlore.dev>
In-Reply-To: <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461131364
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -27,34 +27,59 @@
>    <title>Installing a split package</title>
> 
>    <para>
> -   When installing a package via <varname>systemPackages</varname> or <command>nix-env</command> you have several options:
> +   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L289">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.

Linking to a particular line of the `master` ref risks the reference going stale. You can press `y` on GitHub to canonicalize the current URL, which will change it to a blob reference so the line number will always be accurate, at the cost of the linked file not necessarily reflecting what's in `master` anymore. We should probably canonicalize this.

Note that since this PR was submitted, the referenced line number is in fact no longer accurate. The new correspond line number is 310, though we can go ahead and select the whole range too.
```suggestion
   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/f1680774340d5443a1409c3421ced84ac1163ba9/pkgs/stdenv/generic/make-derivation.nix#L310-L320">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.
```
