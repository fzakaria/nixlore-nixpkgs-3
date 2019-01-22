From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 19:12:41 +0000
Message-ID: <54463.rc249921888@nixpkgs.nixlore.dev>
In-Reply-To: <54463@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249921888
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

```suggestion
  cmakeFlags = [
    # srt incorrectly disables GNUInstallDirs when LIBDIR is specified
    "-UCMAKE_INSTALL_LIBDIR"
  ];
```
