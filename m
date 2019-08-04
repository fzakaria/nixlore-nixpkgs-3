From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 04 Aug 2019 22:22:16 +0000
Message-ID: <56255.rc310406217@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r310406217
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -162,6 +162,18 @@
> [...]
> +     The nginx web server previously started its master process as root
> +     privileged, then ran worker processes as a less privileged identity. This
> +     was changed to start all of nginx as a less privileged user (defined by
> +     <literal>services.nginx.user</literal> and
> +     <literal>services.nginx.group</literal>). As a consequence, all files that
> +     are needed for nginx to run (included configuration fragments, SSL
> +     certificates and keys, etc.) must now be readable by this less privileged
> +     identity.

I would use "user/group" rather than "identity", as that's a word with no specific meaning in this context.
