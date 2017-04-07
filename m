From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Fri, 07 Apr 2017 07:59:19 +0000
Message-ID: <24700.rc110335940@nixpkgs.nixlore.dev>
In-Reply-To: <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110335940
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -18,12 +18,36 @@ stdenv.mkDerivation rec {
> [...]
> +        Source/JavaScriptCore/shell/CMakeFiles/testb3.dir/link.txt \
> +        Source/WebKit2/CMakeFiles/DatabaseProcess.dir/link.txt \
> +        Source/WebKit2/CMakeFiles/NetworkProcess.dir/link.txt \
> +        Source/WebKit2/CMakeFiles/webkit2gtkinjectedbundle.dir/link.txt \
> +        Source/WebKit2/CMakeFiles/WebProcess.dir/link.txt
> +    sed -i "s|\.\./\.\./lib/libWTFGTK\.a|-Wl,-all_load ../../lib/libWTFGTK.a|" \
> +        Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/link.txt
> +  '';

If possible try to use of `substituteInPlace`
