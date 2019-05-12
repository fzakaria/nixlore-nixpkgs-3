From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfitsio: 3.430 -> 3.450
Date: Sun, 12 May 2019 08:42:57 +0000
Message-ID: <61242.rc283126312@nixpkgs.nixlore.dev>
In-Reply-To: <61242.patch.152b1e4dbcd1@nixpkgs.nixlore.dev>
References: <61242@nixpkgs.nixlore.dev> <61242.patch.152b1e4dbcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61242#discussion_r283126312
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -1,19 +1,32 @@
> [...]
> +    sha256 = "0bmrkw6w65zb0k3mszaaqy1f4zjm2hl7njww74nb5v38wvdi4q5z";
>    };
>  
> +  buildInputs = [ bzip2 ];
> +
>    patches = [ ./darwin-curl-config.patch ./darwin-rpath-universal.patch ];
>  
> +  configureFlags = stdenv.lib.optional (bzip2 != null) "--with-bzip2=${bzip2.dev}";

```suggestion
  configureFlags = stdenv.lib.optional (bzip2 != null) "--with-bzip2=${bzip2.out}";
```

Then you wouldn't need the postFixup fix and libcfitsio is still linked to the correct libbz2
```
$ ldd result/lib/libcfitsio.so
[...]
        libbz2.so.1 => /nix/store/wlivxbc4ny21gzq9a561bwx9b4p08m4m-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007f331f773000)
```
