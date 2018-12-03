From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: fix and add extra KDE mirrors
Date: Mon, 03 Dec 2018 22:30:59 +0000
Message-ID: <51480.rc238464108@nixpkgs.nixlore.dev>
In-Reply-To: <51480.patch.20528fd1462f@nixpkgs.nixlore.dev>
References: <51480@nixpkgs.nixlore.dev> <51480.patch.20528fd1462f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51480#discussion_r238464108
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -73,7 +73,9 @@ rec {
>    # Mirrors of ftp://ftp.kde.org/pub/kde/.
>    kde = [
>      "http://download.kde.org/download.php?url="

Could we also do
```suggestion
    "https://download.kde.org/download.php?url="
```

Note that it's a redirect anyway:
```shell
> http -h http://download.kde.org/download.php
HTTP/1.1 301 Moved Permanently
[...]
Location: https://download.kde.org/download.php
```
