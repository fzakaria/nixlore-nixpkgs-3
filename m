From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Sat, 12 Aug 2017 10:36:37 +0000
Message-ID: <28189.rc132815421@nixpkgs.nixlore.dev>
In-Reply-To: <28189.rc132815367@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.rc132815367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r132815421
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

Since only the prestart script has root access, we need to set up the permissions before the service first starts. If no database exists, there is no file to chown so I put the db in a new folder so that we can chown the folder itself.
