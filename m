From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Tue, 27 Aug 2019 03:14:18 +0000
Message-ID: <66600.rc317877655@nixpkgs.nixlore.dev>
In-Reply-To: <66600.rc317423629@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.rc317423629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r317877655
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  buildInputs = [ lzma lzo wget zlib ];
> +
> +  patches = [ patch ];
> +  patchFlags = [ "-p0" ];
> +
> +  postPatch = ''

If I do, the patching phase fails (because it's one level too deep? [See paths in patchfile](https://github.com/devttys0/sasquatch/blob/master/patches/patch0.txt)...)

The patching / building on `sasquatch`'s side looks [pretty hackish](https://github.com/devttys0/sasquatch/blob/master/build.sh#L33-L37)...
