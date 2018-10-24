From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Wed, 24 Oct 2018 09:49:33 +0000
Message-ID: <48927.rc227719255@nixpkgs.nixlore.dev>
In-Reply-To: <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r227719255
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/aperezdc/signify/archive/${version}.tar.gz";
> +    sha256 = "0594vyvkq176xxzaz9xbq8qs0xdnr8s9gkd1prblwpdvnzmw0xvc";
> +  };
> +
> +  doCheck = true;
> +
> +  buildInputs = [ libbsd pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkgconfig ];
  buildInputs = [ libbsd ];
```
