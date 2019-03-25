From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:41:07 +0000
Message-ID: <57611.rc268841455@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268841455
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> +     x86-linux, x86-linux)</literal> package set. Because there is no canonical
> +     <varname>targetPackages</varname> for such a native (<literal>build ==
> +     host == target</literal>) package set, we set their
> +     <varname>targetPackages</varname>
> +    </para>
> +    <para>
> +     Second, it is because this is a frequent source of hard-to-follow
> +     "infinite recursions" / cycles. When only packages sets that don't mention

```suggestion
     "infinite recursions" / cycles. When only package sets that don't mention
```
