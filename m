From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] module system: small eval optimization
Date: Tue, 29 Jan 2019 00:08:17 +0000
Message-ID: <54637.rc251645710@nixpkgs.nixlore.dev>
In-Reply-To: <54637.patch.27982b408e46@nixpkgs.nixlore.dev>
References: <54637@nixpkgs.nixlore.dev> <54637.patch.27982b408e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54637#discussion_r251645710
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -350,6 +350,12 @@
>       See the <literal>fish</literal> <link xlink:href="https://github.com/fish-shell/fish-shell/releases/tag/3.0.0">release notes</link> for more information.
>      </para>
>     </listitem>
> +  <listitem>
> +   <para>
> +    <literal>types.optionSet</literal> is deprecated. Use <literal>types.submodule</literal>

I think this needs more strong wording since "deprecated" might imply that it is still actually working. I would suggest something like
```xml
<literal>types.optionSet</literal> has been removed after a long deprecation period. Use <literal>types.submodule</literal> instead.
```
I guess "removed" is not technically correct but I think it is morally correct 😉
