From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjournalctl: init at 0.6.2
Date: Sun, 03 Jan 2021 15:42:25 +0000
Message-ID: <78815.rc551021267@nixpkgs.nixlore.dev>
In-Reply-To: <78815.rc449938311@nixpkgs.nixlore.dev>
References: <78815@nixpkgs.nixlore.dev> <78815.rc449938311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78815#discussion_r551021267
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "pentix";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "08qfcf5yrfzsis9gkawkhshwmmi0jqw8xv23925hqass4a2xz704";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace qjournalctl.pro --replace /usr/ $out/

I'm trying to pick up this PR. How could this be achieved? By providing a patch for the .pro file?
