From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdis: init at 0.1.9
Date: Fri, 21 Feb 2020 21:07:58 +0000
Message-ID: <80669.rc382806296@nixpkgs.nixlore.dev>
In-Reply-To: <80669.patch.a08a4165c8b7@nixpkgs.nixlore.dev>
References: <80669@nixpkgs.nixlore.dev> <80669.patch.a08a4165c8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80669#discussion_r382806296
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/webdis/default.nix b/pkgs/development/tools/database/webdis/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1hwdmasdr09zlm2pw91wygc87xq2gyg8mi0lb8yqm5nimw5vnzpq";
> +  };
> +
> +  buildInputs = [ hiredis http-parser jansson libevent ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

Isn't this enabled by default? If not, please explain in a comment what's the reason to adding this.
