From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Sun, 05 Mar 2017 11:07:43 +0000
Message-ID: <23511.rc104310012@nixpkgs.nixlore.dev>
In-Reply-To: <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev> <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#discussion_r104310012
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -19,98 +19,98 @@
>  #                                   are read first and used as VALS
>  # --suffix-contents
>  makeWrapper() {
> -    local original=$1
> -    local wrapper=$2
> +    local original="$1"
> +    local wrapper="$2"

FYI, someone pointed out to me once that these quotes:

```
local original="$1"
```

are unneeded. But I tend to add them anyway :-)
