From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgp: init at 2.7
Date: Tue, 21 Jan 2020 20:40:28 +0000
Message-ID: <76616.rc369231421@nixpkgs.nixlore.dev>
In-Reply-To: <76616.patch.095ba56c3781@nixpkgs.nixlore.dev>
References: <76616@nixpkgs.nixlore.dev> <76616.patch.095ba56c3781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76616#discussion_r369231421
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imgp/default.nix b/pkgs/applications/graphics/imgp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +

just to ensure that the package is able to import itself and dependencies correctly:
```suggestion

  checkPhase = ''
    $out/bin/impg --help
  '';
```

it's better than nothing
