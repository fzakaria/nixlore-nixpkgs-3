From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:37:59 +0000
Message-ID: <57611.rc268840254@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268840254
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +    on <varname>mkDerivation</varname> to override dependencies.] What this
> +    means is the vast majority of packages do not use any explicit package set
> +    to populate their dependencies, just using whatever
> +    <varname>callPackage</varname> gives them even if they do correctly sort
> +    their dependencies into the multiple lists described above. And indeed,
> +    asking that users both sort their dependencies, <emphasis>and</emphasis>
> +    take them from the right attribute set, is both too onerous and redundant,
> +    so the recommend approach (for now) is to continue just categorizing by

```suggestion
    so the recommended approach (for now) is to continue just categorizing by
```
