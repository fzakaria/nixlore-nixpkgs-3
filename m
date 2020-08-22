From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Sat, 22 Aug 2020 14:50:05 +0000
Message-ID: <76794.rc475098189@nixpkgs.nixlore.dev>
In-Reply-To: <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r475098189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -22,39 +22,69 @@
> [...]
> +   <para>
> +    <command>nix-env</command> lacks an easy way to select the outputs to install. When installing a package, <command>nix-env</command> always installs the outputs listed in <varname>meta.outputsToInstall</varname>, even when the user explicitly selects an output.
> +   </para>
> +
> +   <warning>
>      <para>
> -     TODO: more about tweaking the attribute, etc.
> +     <command>nix-env</command> silenty disregards the outputs selected by the user, and instead installs the outputs from <varname>meta.outputsToInstall</varname>. For example,

This is already mentioned in the paragraph above. Can probably remove the warning section.
