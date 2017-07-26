From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 17:38:38 +0000
Message-ID: <27657.c318127833@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318127833
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
```
        for file in "$dir"/*; do
            if [ "${libs[${file##*/}]}" ]; then
```
turned out to be even faster than this
```
        pushd "$dir" &>/dev/null || continue
        for file in *; do
            if [ "${libs[$file]}" ]; then
```
so I updated the pull request (and also replaced `*` with `lib*.so`).
