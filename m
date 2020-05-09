From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dovecot plugin for Full Text Search (FTS) with Xapian
Date: Sat, 09 May 2020 08:57:18 +0000
Message-ID: <78780.rc422471833@nixpkgs.nixlore.dev>
In-Reply-To: <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
References: <78780@nixpkgs.nixlore.dev> <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78780#discussion_r422471833
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grosjo";
> +    repo = "fts-xapian";
> +    rev = "1.2.11a";
> +    sha256 = "1n9bvv2rgnmmpm472y067yfzwah39ig1ziwyk5gmrbg0k54x81dk";
> +  };
> +
> +  buildInputs = [ dovecot autoconf automake libtool pkg-config xapian icu64 ];

autoconf, automake, libtool and pkg-config should be nativeBuildInputs
