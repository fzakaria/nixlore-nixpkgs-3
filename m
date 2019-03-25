From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:32:20 +0000
Message-ID: <57611.rc268837897@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268837897
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -218,93 +219,119 @@
> [...]
> -    three platforms for all its transitive dependencies. This is the most
> -    important guiding principle behind cross-compilation with Nixpkgs, and will
> -    be called the <wordasword>sliding window principle</wordasword>.
> +    If both the dependency and depending packages aren't compilers or other
> +    machine-code-producing tools, we're done. And indeed
> +    <varname>buildInputs</varname> and <varname>nativeBuildInputs</varname>
> +    have covered these simpler build-time and run-time (respectively) changes
> +    for many years. But if the depedency does produce machine code, we might

```suggestion
    for many years. But if the dependency does produce machine code, we might
```
