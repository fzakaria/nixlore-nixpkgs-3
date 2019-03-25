From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:49:47 +0000
Message-ID: <57611.rc268844751@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268844751
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +     </listitem>
> +    </orderedlist>
> +    In each stage, <varname>pkgsBuildHost</varname> refers the the previous
> +    stage, <varname>pkgsBuildBuild</varname> refers to the one before that, and
> +    <varname>pkgsHostTarget</varname> refers to the current one, and
> +    <varname>pkgsTargetTarget</varname> refers to the next one. When there is
> +    no previous or next stage, they instead refer to the current stage. Note
> +    how all the invariants about the mapping between dependency and depending

```suggestion
    how all the invariants regarding the mapping between dependency and depending
```
