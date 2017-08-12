From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Sat, 12 Aug 2017 13:31:29 +0000
Message-ID: <28189.rc132818082@nixpkgs.nixlore.dev>
In-Reply-To: <28189.rc132815367@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.rc132815367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r132818082
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -154,6 +154,15 @@ rmdir /var/lib/ipfs/.ipfs
> [...]
>    </listitem>
> +  <listitem>
> +    <para>
> +      <literal>services.firefox.syncserver</literal> now runs by default as a
> +      non-root user. You may have to fix permissions on the database and secret
> +      file, or set it to run as root. To accomodate this change, the default
> +      sqlite database location has also been changed. Refer to the description
> +      of the options for more details.

I could make the script move the existing database if it exists, to avoid breaking stuff
