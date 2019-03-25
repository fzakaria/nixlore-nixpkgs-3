From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:46:15 +0000
Message-ID: <57611.rc268843404@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268843404
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +     also means they are present in native and cross builds alike, and so more
> +     likely to be caught by CI and other users.
> +    </para>
> +    <para>
> +     Thirdly, it is because everything target-mentioning only exists to
> +     accommodate compilers with lousy build systems that insist on the compiler
> +     itself and standard library being built together. Of course that is bad
> +     because bigger derivation means longer rebuilds. It is also subpar because

```suggestion
     because bigger derivations means longer rebuilds. It is also problematic because
```
