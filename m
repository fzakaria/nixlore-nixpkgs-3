From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:14:39 +0000
Message-ID: <18380.rc85962513@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85962513
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -65,4 +65,68 @@ options = {
> [...]
> +
> +  <para>By using extended option types, it is possible to create a placeholder
> +    option in the service (<xref linkend='ex-option-declaration-eot-service'
> +      />), and to extend it in each backend module (<xref
> +      linkend='ex-option-declaration-eot-backend-bar' />, <xref
> +      linkend='ex-option-declaration-eot-backend-baz' />). As a result,
> +    <literal>services.foo.backend</literal> option values can be added or
> +    removed without changing the service module file.</para>

nit: we cannot remove, unless we do not include a module.
