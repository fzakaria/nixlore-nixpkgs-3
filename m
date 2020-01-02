From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Thu, 02 Jan 2020 07:51:00 +0000
Message-ID: <75031.rc362390647@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r362390647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -257,14 +257,65 @@
> [...]
> +             set. Enabling this only has a benefit when the submodule defines an option named
> +             <literal>config</literal> or <literal>options</literal>. In such a case it would
> +             allow the option to be set with <literal>the-submodule.config = "value"</literal>
> +             instead of requiring <literal>the-submodule.config.config = "value"</literal>.
> +             This is because only when modules <emphasis>don&apos;t</emphasis> set the
> +             <literal>config</literal> or <literal>options</literal> keys, all keys are interpreted
> +             as option definitions in the <literal>config</literal> section. Enabling this option
> +             explicitly puts all definitions in the <literal>config</literal> section.

```suggestion
             implicitly puts all attributes in the <literal>config</literal> section.
```
implicitly: because it doesn't show in the syntax
attributes: because this discusses a low level behavior that merely assumes the attributes will be definitions
