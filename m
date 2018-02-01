From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 01 Feb 2018 02:24:10 +0000
Message-ID: <34028.rc165244921@nixpkgs.nixlore.dev>
In-Reply-To: <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r165244921
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
> @@ -160,6 +160,52 @@ following incompatible changes:</para>
> [...]
> +            access to the database and to change the <literal>username</literal> to <literal>matomo</literal>
> +            in the <literal>[database]</literal> section of <filename>/var/lib/matomo/config/config.ini.php</filename>.
> +          </para>
> +        </listitem>
> +        <listitem>
> +          <para>
> +            You should probably rename your database to keep things clean,
> +            but this is not strictly required and not enforced.

Matomo should obviously break if this assumption fails in the future, although I'm not suggesting it is Nix's responsibilty to monitor all its software for backwards incompatible changes. It is easy to forget piwik is running, particularly with a stale blog like mine :)
