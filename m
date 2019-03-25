From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:37:08 +0000
Message-ID: <57611.rc268839890@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268839890
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +   <para>
> +    Now, for most of Nixpkgs's history, there was no
> +    <varname>pkgsFooBar</varname> attributes, and most packages have not been
> +    refactored to use it explicitly. Prior to those, there were just
> +    <varname>buildPackages</varname>, <varname>pkgs</varname>, and
> +    <varname>targetPackages</varname>. Those are now redefined as aliases to
> +    <varname>pkgsBuildHost</varname>, <varname>pkgsHostTarget</varname>, and
> +    <varname>pkgsTargetTarget</varname>. It is fine, indeed if anything

```suggestion
    <varname>pkgsTargetTarget</varname>. It is acceptable, even
```
