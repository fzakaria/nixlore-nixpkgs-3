From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 20:01:24 +0000
Message-ID: <63097.rc293553223@nixpkgs.nixlore.dev>
In-Reply-To: <63097.rc293535026@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.rc293535026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r293553223
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
>      sha256 = "1hl9s69a5ql5nckc0ifh2fzlgsgv1wsn6yhqkpnrhasqkhj0hgv4";
>    };
>  
> -  outputs = [ "out" "dev" ];

That was mostly a fix for the input to work. Definitely should fix this, when I can understand what is the correct build input so that the header files can be found by cmake.

I'm stuck with an error of the form:

```
CMake Error in thrift/lib/cpp/CMakeLists.txt:
  Imported target "fmt::fmt" includes non-existent path

    "/nix/store/lqp242i98mb25adbsmn5kla8v5mmbbcr-fmt-5.3.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

when using fmt.dev as build input. Looks like Cmake gets the wrong fmt directory (should be `-dev`).
