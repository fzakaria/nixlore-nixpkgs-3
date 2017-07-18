From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 18 Jul 2017 00:19:16 +0000
Message-ID: <26805.rc127857993@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127857993
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,180 @@ genericBuild
> [...]
>    <varlistentry>
>      <term><varname>nativeBuildInputs</varname></term>
> +    <listitem>
> +      <para>
> +        A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's host platform.
> +        This means a <literal>-1</literal> offset from the new derivation's platforms.
> +        They are programs/libraries used at build time that, if they are a compiler or similar tool, produce code to run at run time—i.e. tools used to build the current derivations.
> +      If dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it here, rather than in <varname>preNativeBuildInputs</varname>.

-> If the dependency + weird indentation
