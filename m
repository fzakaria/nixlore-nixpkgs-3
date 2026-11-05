From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Thu, 05 Nov 2026 06:57:42 +0000
Message-ID: <555814.rc4477489555@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r4477489555
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105065742.GoTpggnCoqjeQSfTFTbosnE2Pt06TJ9ZqneH5JFjx-k@z>

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    comment = "Desktop agent harness control surface";
> +    exec = "t3code-desktop %U";
> +    terminal = false;
> +    icon = "t3code";
> +    startupWMClass = "t3code";
> +    categories = [ "Development" ];
> +    mimeTypes = [ "x-scheme-handler/t3code" ];
> +  };

```suggestion
  desktopItem = makeDesktopItem {
    name = "com.t3tools.T3Code";
    desktopName = appName;
    comment = "Desktop agent harness control surface";
    exec = "t3code-desktop %U";
    terminal = false;
    icon = "t3code";
    startupWMClass = "com.t3tools.T3Code";
    categories = [ "Development" ];
    mimeTypes = [ "x-scheme-handler/t3code" ];
  };
```

- #583488
