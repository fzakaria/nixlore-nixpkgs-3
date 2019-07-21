From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fxlinuxprint: init at 1.1.2-1
Date: Sun, 21 Jul 2019 02:45:32 +0000
Message-ID: <65196.rc305599532@nixpkgs.nixlore.dev>
In-Reply-To: <65196.patch.d6e03ca5cf1b@nixpkgs.nixlore.dev>
References: <65196@nixpkgs.nixlore.dev> <65196.patch.d6e03ca5cf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65196#discussion_r305599532
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprint/default.nix b/pkgs/misc/cups/drivers/fxlinuxprint/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "1mv07ch6ysk9bknfmjqsgxb803sj6vfin29s9knaqv17jvgyh0n3";
> +    curlOpts = "--user-agent Mozilla/5.0";  # HTTP 410 otherwise
> +  };
> +
> +  nativeBuildInputs = [ dpkg autoPatchelfHook ];
> +  buildInputs = [ cups ];
> +
> +  buildPhase = ":";  # nothing to build

```suggestion
  dontBuild = true;
```

also a good idea to add `dontConfigure = true;`.
