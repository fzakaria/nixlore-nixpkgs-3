From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 08:49:26 +0000
Message-ID: <27609.c317990730@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-317990730
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Before the rewrite of the core of `expandResponseParams` in C, it was not taking 3 minutes like you say. It was taking 2 seconds for largest known input, after the optimization of bash code in #26554. And here also there is no need to change the language if what is needed is to change the algorithm. Here is a more efficient one than the code that you wrote, since it builds just one associative array for the libs, rather than one for each directory:
```bash
    declare -A libs
    addToLibs() {
        libs["lib$1.so"]=1
    }

    for dir in $libPath; do
        cd "$dir" 2>/dev/null || continue
        for file in *; do
            if [ "${libs[$file]}" ]; then
                addToRPath $dir
                break
            fi
        done
        cd - >/dev/null
    done
```
