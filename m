From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sat, 03 Jun 2017 20:49:59 +0000
Message-ID: <26345.rc119994877@nixpkgs.nixlore.dev>
In-Reply-To: <26345.patch.8c6fada372db@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev> <26345.patch.8c6fada372db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#discussion_r119994877
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -318,7 +318,13 @@ containing some shell commands to be executed, or by redefining the
>  shell function
>  <varname><replaceable>name</replaceable>Phase</varname>.  The former
>  is convenient to override a phase from the derivation, while the
> -latter is convenient from a build script.</para>
> +latter is convenient from a build script.
> +
> +However, typically one only wants to <emphasis>add</emphasis> some

Well, yes, but what if I really want to _replace_ the default phase behavior, but keep the hooks. We should really explain that.
