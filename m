From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 05 Aug 2020 10:05:04 +0000
Message-ID: <82743.rc465616259@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r465616259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
> @@ -0,0 +1,69 @@
> [...]
> + </para>
> + <para>
> +  This feature can be enabled by using the option <literal>_module.freeformType</literal> to define a freeform type. By doing this, all assigments without an associated option will get merged using the freeform type and combined into the resulting <literal>config</literal> set. Since this feature influences the whole module evaluation, it is mostly recommended for submodule options only.
> + </para>
> + <example xml:id="ex-freeform-module">
> +  <title>Freeform submodule</title>
> +  <para>
> +   The following shows a submodule assigning a freeform type that allows arbitrary <literal>str</literal> attribute values, but also declares an option for the <literal>port</literal> attribute to have it type-checked and assign a default value.

```suggestion
   The following shows a submodule assigning a freeform type that allows arbitrary attributes with <literal>str</literal> values below <literal>settings</literal>, but also declares an option for the <literal>settings.port</literal> attribute to have it type-checked and assign a default value.
```
