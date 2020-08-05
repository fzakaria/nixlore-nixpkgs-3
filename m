From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 05 Aug 2020 10:40:43 +0000
Message-ID: <82743.rc465634453@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r465634453
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -167,13 +167,51 @@ in {
> [...]
> +     <example xml:id="ex-settings-typed-attrs">
> +      <title>Declaring a type-checked <literal>settings</literal> attribute</title>
> +      <para>
> +       We extend above example using freeform modules to declare an option for the port, which will enforce it to be a valid integer and make it show up in the manual.
> +      </para>
> +<programlisting>
> +settings = lib.mkOption {
> +  # Setting this type allows for correct merging behavior

```suggestion
```

Although defaults can be considered _merging behavior_ it's not so evident from the example. I've mentioned merging behavior in an earlier suggestion, so that may be sufficient to cover it. Though perhaps a different example can demonstrate the value of custom merging behavior?
