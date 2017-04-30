From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Sun, 30 Apr 2017 17:43:39 +0000
Message-ID: <25184.c298245986@nixpkgs.nixlore.dev>
In-Reply-To: <25184@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184#issuecomment-298245986
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other packages, omitting subdirectories had directly caused problems.

You are correct, in this case, we could get away with something like
```
for path in ${stdenv.lib.concatStringsSep " " paths}; do
  if [ -d "$path/bin" ]; then
    cd "$path/bin"
    for prg in *; do
      if [[ -f "$prg" && -x "$prg" ]]; then
        rm -f "$out/bin/$prg"
        makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set PYTHONHOME "$out"
      fi
    done
  fi
done
```
