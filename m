From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: 2019.3.46 -> 2019.4.1
Date: Thu, 28 Nov 2019 11:02:06 +0000
Message-ID: <73974.rc351719349@nixpkgs.nixlore.dev>
In-Reply-To: <73974.patch.4773059270dc@nixpkgs.nixlore.dev>
References: <73974@nixpkgs.nixlore.dev> <73974.patch.4773059270dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73974#discussion_r351719349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,29 @@
> [...]
> -    EOF
> -
> -    chmod +x $out/bin/sourcetrail
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ boost168 cmake qt512.qtbase qt512.qtsvg ];
> +  buildInputs = [ dbus expat git openssl python3 zlib ];

```suggestion
  buildInputs = [ boost168 qt512.qtbase qt512.qtsvg dbus expat git openssl python3 zlib ];
```

Is `git` needed at runtime? I doubt it will get picked up from here.
Are specific versions of boost and Qt needed? If so, there should be a comment with explanation. Though more generic versions are preferred whenever possible.
