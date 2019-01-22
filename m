From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 17:04:35 +0000
Message-ID: <54463.rc249874229@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249851557@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249851557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249874229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/srt/default.nix b/pkgs/development/libraries/srt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0cv73j9c8024p6pg16c4hiryiv4jpgrfj2xhfdaprsikmkdnygmz";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ openssl ];
> +
> +  configurePhase = "cmake . -DCMAKE_INSTALL_PREFIX=$out";

```nix
  cmakeFlags = [
    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
    "-UCMAKE_CXX_COMPILER"
    "-UCMAKE_C_COMPILER"
    "-UCMAKE_AR"
    "-UCMAKE_RANLIB"
    "-UCMAKE_STRIP"
    "-UCMAKE_FIND_FRAMEWORK"
    "-UCMAKE_OSX_SYSROOT"
    "-UCMAKE_OSX_DEPLOYMENT_TARGET"
    "-UCMAKE_POLICY_DEFAULT_CMP0025"
    "-UCMAKE_INSTALL_NAME_DIR"
    "-UCMAKE_INSTALL_LIBDIR"
    "-UCMAKE_INSTALL_INCLUDEDIR"
    "-UCMAKE_BUILD_TYPE"
    "-UCMAKE_SKIP_BUILD_RPATH"
  ];
```

works. One of these is the issue.
