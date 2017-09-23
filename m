From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: MySQL declarative users/databases
Date: Sat, 23 Sep 2017 13:57:37 +0000
Message-ID: <29695.rc140634001@nixpkgs.nixlore.dev>
In-Reply-To: <29695.patch.c2dfe1e87be4@nixpkgs.nixlore.dev>
References: <29695@nixpkgs.nixlore.dev> <29695.patch.c2dfe1e87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29695#discussion_r140634001
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -202,6 +202,43 @@ rmdir /var/lib/ipfs/.ipfs
> [...]
> +      If you have previously created a MySQL <literal>root</literal>
> +      user <emphasis>with a password</emphasis>, you will need to
> +      recreate the <literal>root</literal> user for unix socket
> +      authentication before using the new options. This can be done by
> +      running the following SQL script:
> +
> +<programlisting language="sql">
> +DROP USER 'root'@'localhost';

FWIW you don't need to drop the localhost user prior to creating the % user.
