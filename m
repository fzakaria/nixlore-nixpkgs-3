From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 21:04:51 +0000
Message-ID: <34028.rc170092524@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165244921@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165244921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170092524
X-GitHub-Login: florianjacob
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

:+1: I phrased this too hard, there's no assumption by matomo source code or by the NixOS package how the database is named, and I don't expect there'll be one from the matomo side ever, meaning you're totaly free to name your database `banana` if you like. This is merely a reminder by me, to reduce suprises with the user's backup scripts or something. I came up with a weaker wording that hopefully gets this across better!
