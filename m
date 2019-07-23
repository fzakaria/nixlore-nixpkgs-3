From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 11:23:59 +0000
Message-ID: <61438.rc306265237@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304327290@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304327290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306265237
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +   snappy
> +   libtool
> +   thrift-0_10
> +  ];
> +
> +  configurePhase = ''
> +     patchShebangs ./configure.py
> +    ./configure.py --mode=release

Great point! 

What I'm trying to do, instead of overriding the `configurePhase`, is this:

```
  configureScript = "./configure.py";
  configureFlags = [ "--mode=release" ];
  dontAddPrefix = true;
```

However for some reason, whenever `cmake` is available as a `nativeBuildInput`, it ignores my overrides and tries to use `cmake` instead.
