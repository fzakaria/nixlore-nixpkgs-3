From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:49:00 +0000
Message-ID: <57611.rc268844448@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268844448
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +   <para>
> +    Each of the package sets described above come from a single bootstrapping
> +    stage. While <filename>pkgs/top-level/default.nix</filename>, coordinates
> +    the composition of stages at a high level,
> +    <filename>pkgs/top-level/stage.nix</filename> "ties the knot" (creates the
> +    fixed point) of each stage. The package sets are defined per-stage however,
> +    so they can be thought of as edges between stages (the nodes) in a graph.
> +    Compositions like <literal>pkgsBuildTarget.TargetPackages</literal> can be

```suggestion
    Compositions like <literal>pkgsBuildTarget.targetPackages</literal> can be
```
