From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libargon2: init at 20161029
Date: Sun, 09 Jul 2017 21:39:27 +0000
Message-ID: <27264.rc126316047@nixpkgs.nixlore.dev>
In-Reply-To: <27264@nixpkgs.nixlore.dev>
References: <27264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27264#discussion_r126316047
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/pkgconfig.patch b/pkgs/development/libraries/libargon2/pkgconfig.patch
> @@ -0,0 +1,23 @@
> [...]
> +-libdir=${prefix}/lib/@HOST_MULTIARCH@
> ++libdir=${prefix}/lib/
> + includedir=${prefix}/include
> + 
> + Name: libargon2
> + Description: Development libraries for libargon2
> +-Version: @UPSTREAM_VER@
> ++Version: ${version}

You can achieve the same without a patch by using:

```
substitute libargon2.pc  $out/lib/pkgconfig/libargon2.pc \
   --replace @UPSTREAM_VER@ "${version}"
   --replace @HOST_MULTIARCH@ ""
```

during install.
