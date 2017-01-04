From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] mitmproxy: 0.17.1 -> 1.0.2
Date: Wed, 04 Jan 2017 08:48:04 +0000
Message-ID: <21639.rc94546041@nixpkgs.nixlore.dev>
In-Reply-To: <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
References: <21639@nixpkgs.nixlore.dev> <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21639#discussion_r94546041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    pyopenssl pyasn1 urwid pillow flask click pyperclip blinker
> +    construct pyparsing html2text tornado brotlipy requests2
> +    sortedcontainers passlib cssutils h2 ruamel_yaml jsbeautifier
> +    watchdog editorconfig
> +  ];
> +
> +  doCheck = false;

no tests? Please always include a comment with the reason why tests are disabled.
