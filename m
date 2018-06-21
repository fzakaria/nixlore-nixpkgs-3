From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 14:43:00 +0000
Message-ID: <42325.rc197159963@nixpkgs.nixlore.dev>
In-Reply-To: <42325.rc197141934@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.rc197141934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197159963
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gnome3.gtk.dev
> +    pkgconfig
> +  ];
> +
> +  doCheck = false;
> +  # TODO: seems like tests need a display:

seems to fail with this:
```
FAIL: test-file-metadata
========================

/file/get_set_metadata: OK
/file/load_save_metadata_sync:
(./test-file-metadata:20931): Tepl-WARNING **: 14:41:36.942: GVfs metadata is not supported. Fallback to TeplMetadataManager. Either GVfs is not correctly installed or GVfs metadata are not supported on this platform. In the latter case, you should configure Tepl with --disable-gvfs-metadata.
FAIL test-file-metadata (exit status: 133)
```

I'll try to find a solution
