From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:40:10 +0000
Message-ID: <57611.rc268841114@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268841114
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -222,9 +222,10 @@ genericBuild
> [...]
>     But even if one is not cross compiling, the platforms imply whether or not
>     the dependency is needed at run-time or build-time, a concept that makes
> -   perfect sense outside of cross compilation. For now, the run-time/build-time
> -   distinction is just a hint for mental clarity, but in the future it perhaps
> -   could be enforced.
> +   perfect sense outside of cross compilation. By default, the
> +   run-time/build-time distinction is just a hint for mental clarity, but with
> +   <varname>strictDeps</varname> set it is somewhat enforced even in the native

```suggestion
   <varname>strictDeps</varname> set it is enforced even in the native
```
