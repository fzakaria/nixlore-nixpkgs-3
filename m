From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Tue, 13 Jan 2015 03:41:43 +0000
Message-ID: <5714.c69691232@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69691232
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one seems to work for me, but it might be overly complicated:

``` bash
    local tempfile="$(mktemp -t "$(basename "$output")".XXXXXXXXXX)"
    printf "%s" "$content" > "$tempfile"
    if [ -x "$output" ]; then chmod +x "$tempfile"; fi
    mv -f "$tempfile" "$output"
```
