From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 10:02:13 +0000
Message-ID: <86347.rc417897237@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417897237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +
> +  <para>
> +   The <filename>dnskeys.conf</filename> and <filename>certs.secret</filename>
> +   must be kept secure and thus you should not keep their contents in your
> +   Nix config. Instead, generate them one time with these commands:
> +  </para>
> +
> +<programlisting>

There's no such `/var/secrets` in nixpkgs. There's `/run/keys` for nonlocal secrets, and some occurences of`/var/lib/secrets` for more persistent ones. I'd propose to use the latter in this example.
