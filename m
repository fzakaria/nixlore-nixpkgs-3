From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove references to podofo to reduce closure size
Date: Wed, 07 Nov 2018 19:07:06 +0000
Message-ID: <49856.rc231637805@nixpkgs.nixlore.dev>
In-Reply-To: <49856.patch.13e1235a8024@nixpkgs.nixlore.dev>
References: <49856@nixpkgs.nixlore.dev> <49856.patch.13e1235a8024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49856#discussion_r231637805
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -88,6 +88,15 @@ stdenv.mkDerivation rec {
> [...]
> +  # Remove some references to shrink the closure size. This reference (as of
> +  # 2018-11-06) was a single string like the following:
> +  #   /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-podofo-0.9.6-dev/include/podofo/base/PdfVariant.h
> +  preFixup = ''
> +    remove-references-to -t ${podofo.dev} $out/lib/calibre/calibre/plugins/podofo.so
> +  '';
> +
> +  disallowedReferences = [ podofo.dev ];

Is podofo.out still there?
