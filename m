From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 18:32:16 +0000
Message-ID: <46844.rc218546072@nixpkgs.nixlore.dev>
In-Reply-To: <46844.rc218521446@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.rc218521446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r218546072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libuuid
> +    pkgconfig
> +    sane-backends
> +    podofo
> +    libjpeg
> +    djvulibre
> +    tesseract
> +    poppler.dev

IIRC this will do the same thing as adding just poppler, all outputs will be added to build closure. As for the runtime closure, Nix just greps for store locations in the produced outputs, so unless the build instructions just copy environment variables (e.g [pitivi](https://github.com/NixOS/nixpkgs/blob/747450ef4927078376984947be2a2679699faa5b/pkgs/applications/video/pitivi/prevent-closure-contamination.patch)) it should be alright.
