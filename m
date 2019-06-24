From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: remind to drop kernels that will get EOL'd
Date: Mon, 24 Jun 2019 15:22:53 +0000
Message-ID: <63735.rc296778990@nixpkgs.nixlore.dev>
In-Reply-To: <63735.patch.6a2abeb6b41c@nixpkgs.nixlore.dev>
References: <63735@nixpkgs.nixlore.dev> <63735.patch.6a2abeb6b41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63735#discussion_r296778990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -98,6 +98,16 @@
>        <literal>stableBranch</literal> set to false.
>       </para>
>      </listitem>
> +    <listitem>
> +     <para>
> +      Remove software that we know we will not be able to support,

```suggestion
      Remove attributes that we know we will not be able to support,
```

There may be attributes for specific versions of software that we won’t be able to support, which shouldn’t be included, but other, more generic attributes that refer to the same software at the time of release, that we might just change to some different, compatible software. Compare `linux_5_0` with `linux_latest`.

There’s probably a bit of a policy discussion to have around to what extent these attributes area good idea in stable, but either way I think this wording would be clearer.
