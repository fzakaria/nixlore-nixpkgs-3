From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 22:20:35 +0000
Message-ID: <63553.rc299238921@nixpkgs.nixlore.dev>
In-Reply-To: <63553.patch.8eef91260fec@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev> <63553.patch.8eef91260fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#discussion_r299238921
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-def.xml b/nixos/doc/manual/development/option-def.xml
> @@ -74,6 +74,12 @@ services.openssh.enable = mkOverride 10 false;
>     discarded. The function <varname>mkForce</varname> is equal to
>     <varname>mkOverride 50</varname>.
>    </para>
> +  <para>
> +   The function <varname>mkOverrideUnset</varname> can be used instead to
> +   remove an attribute that was defined in another module. It also takes a
> +   priority, but no replacement value. <varname>mkUnset</varname> is equal to

Generally I would avoid starting a sentence with a piece of code. Perhaps something like
```suggestion
   priority, but no replacement value. For convenience, <varname>mkUnset</varname> is equal to
```
?
