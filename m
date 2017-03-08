From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Wed, 08 Mar 2017 01:24:03 +0000
Message-ID: <23590.rc104824470@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r104824470
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -188,6 +188,23 @@
> [...]
> +    <title>After the final release time</title>
> +    <itemizedlist spacing="compact">
> +      <listitem>
> +        <para>
> +          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by updating
> +          the <literal>state</literal> field in the <literal>.version-state.nix</literal> file to
> +          the desired state. It's recommended to also add a <literal>description</literal> field in that file
> +          to give the user instructions on how to actually upgrade.

When marking a release as deprecated, it should likely also include a note in the description about when it will go from deprecated to unsupported.
