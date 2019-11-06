From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 20:55:21 +0000
Message-ID: <72932.rc343322507@nixpkgs.nixlore.dev>
In-Reply-To: <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343322507
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -0,0 +1,51 @@
> [...]
> +from os.path import dirname
> +from urllib.request import urlopen
> +
> +DEB_URL = "https://dl.google.com/linux/chrome/deb/pool/main/g"
> +BUCKET_URL = "https://commondatastorage.googleapis.com/chromium-browser-official";
> +
> +def nix_prefetch_url(url, hash="sha256"):
> +    out = subprocess.check_output(["nix-prefetch-url", "--type", hash, url])

This will break the whole updating process if `omahaproxy` refers to a tarball that doesn't exist. That's why I did the `md5`/`sha1` collision in the first place (it's basically the same as `builtins.tryEval (builtins.fetchurl url)`).

For example, right now the following is returned by `omahaproxy`:

| os    | channel | current_version | previous_version | current_reldate | previous_reldate | branch_base_commit                       | branch_base_position | branch_commit                            | true_branch | v8_version |
| ----- | ------- | --------------- | ---------------- | --------------- | ---------------- | ---------------------------------------- | -------------------- | ---------------------------------------- | ----------- | ---------- |
| linux | dev     | 80.0.3955.4     | 79.0.3945.16     | 11/01/19        | 10/29/19         | 1be17a97af38b81c6b4bd01cd698e8329f62857b | 710886               | 2fa66c8c902846e47cab48edf8aea6c8b4e3a2d8 | 3955        | 8.0.113    |
| linux | beta    | 79.0.3945.16    | 78.0.3904.85     | 10/31/19        | 10/30/19         | e4635fff7defbae0f9c29e798349f6fc0cce4b1b | 706915               | 66fad076c1051f8d10555c8fe1de36f6a8effc69 | 3945        | 7.9.317.14 |
| linux | stable  | 78.0.3904.97    | 78.0.3904.87     | 11/06/19        | 10/31/19         | 675968a8c657a3bd9c1c2c20c5d2935577bbc5e6 | 693954               | 2fa4ee555b8b5b382d68e1118ab7e6eac293a039 | 3904        | 7.8.279.23 |
|       |

However, `https://commondatastorage.googleapis.com/chromium-browser-official/chromium-78.0.3904.97.tar.xz` currently returns with HTTP 404.

Furthermore, the use of `nix-prefetch-url` here will shovel the whole tarball into memory, so executing these in parallel will cause trouble on machines with limited amount of memory.
