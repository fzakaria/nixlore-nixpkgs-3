From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Mon, 11 Mar 2019 16:39:06 +0000
Message-ID: <56255.rc264322160@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc264319821@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc264319821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r264322160
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -479,6 +479,18 @@
> [...]
> +     was changed to start all of nginx as a less privileged user (defined by
> +     <literal>services.nginx.user</literal> and
> +     <literal>services.nginx.group</literal>). As a consequence, all files that
> +     are needed for nginx to run (included configuration fragments, SSL
> +     certificates and keys, etc.) must now be readable by this less privileged
> +     identity.
> +    </para>
> +   </listitem>

On the test machine starts normally
