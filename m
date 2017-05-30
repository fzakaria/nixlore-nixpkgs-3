From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup PostgreSQL for state version 17.09
Date: Tue, 30 May 2017 19:59:47 +0000
Message-ID: <25753.rc119199665@nixpkgs.nixlore.dev>
In-Reply-To: <25753.patch.50d7cbe4c477@nixpkgs.nixlore.dev>
References: <25753@nixpkgs.nixlore.dev> <25753.patch.50d7cbe4c477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25753#discussion_r119199665
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -78,6 +78,14 @@ rmdir /var/lib/ipfs/.ipfs
> [...]
>      </para>
>    </listitem>
> +  <listitem>
> +    <para>
> +      The <literal>postgres</literal> superuser name has changed from <literal>root</literal> to <literal>postgres</literal> to more closely follow what other Linux distributions are doing.
> +    </para>
> +    <para>
> +      The <literal>postgres</literal> default <literal>dataDir</literal> has changed from <literal>/var/lib/postgres</literal> to <literal>/var/db/postgresql/$psqlSchema</literal> where $psqlSchema is 9.6 for example.

The rename described here is the wrong way around (my fault). It should be `from /var/db/postgres to /var/lib/postgres/$psqlSchema`
