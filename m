From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Sun, 14 Apr 2019 02:25:55 +0000
Message-ID: <58905.rc275138283@nixpkgs.nixlore.dev>
In-Reply-To: <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev> <58905.patch.77f7ff824d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#discussion_r275138283
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/eggnog-mapper/default.nix b/pkgs/applications/science/biology/eggnog-mapper/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "eggnog-mapper";
> +    rev = "${version}";
> +    sha256 = "1aaaflppy84bhkh2hb5gnzm4xgrz0rz0cgfpadr9w8cva8p0sqdv";
> +  };
> +
> +
> +
> +  patches = [ ./add-scripts-to-setup.patch ];

Why not use the commit directly from upstream?

```
(fetchpatch {
	url = https://github.com/eggnogdb/eggnog-mapper/pull/125/commits/b7828e4c8c1c453e391aef050f06ff3f84ff9faf.patch;
	sha256 = "...";
})
```
