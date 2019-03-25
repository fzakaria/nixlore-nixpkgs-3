From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:50:10 +0000
Message-ID: <57611.rc268844912@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268844912
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +    <varname>pkgsTargetTarget</varname> refers to the next one. When there is
> +    no previous or next stage, they instead refer to the current stage. Note
> +    how all the invariants about the mapping between dependency and depending
> +    packages' build host and target platforms are preserved.
> +    <varname>pkgsBuildTarget</varname> and <varname>pkgsHostHost</varname> are
> +    more complex in that the stage fitting the requirements isn't always a
> +    fixed chain of "prevs" and "nexts" away (modulo the "saturating"
> +    self-references at the ends). We just special case instead. All the primary

```suggestion
    self-references at the ends). We just special case each instead. All the primary
```
