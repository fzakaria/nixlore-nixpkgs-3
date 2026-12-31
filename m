From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 17:35:42 +0000
Message-ID: <607250.rc5111358419@nixpkgs.nixlore.dev>
In-Reply-To: <607250.rc5109581091@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.rc5109581091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5111358419
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    patchelf --add-rpath ${lib.makeLibraryPath dlopenLibs} $out/bin/.misterdownloadmanager-wrapped
> +  '';
> +
> +  # Upstream tests spawn local HTTP/FTP lab servers and exercise the GUI CLI.
> +  doCheck = false;

re-enabled tests (3,344 pass, 3 sandbox skips)
