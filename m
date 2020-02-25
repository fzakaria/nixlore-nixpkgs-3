From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metastore: init at 1.1.2
Date: Tue, 25 Feb 2020 21:19:26 +0000
Message-ID: <80914.rc384132255@nixpkgs.nixlore.dev>
In-Reply-To: <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
References: <80914@nixpkgs.nixlore.dev> <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80914#discussion_r384132255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/metastore/default.nix b/pkgs/os-specific/linux/metastore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "przemoc";
> +    repo = "metastore";
> +    rev = "v${version}";
> +    sha256 = "0mb10wfckswqgi0bq25ncgabnd3iwj7s7hhg3wpcyfgckdynwizv";
> +  };
> +
> +  buildInputs = [ libbsd ];
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=/" ];

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
