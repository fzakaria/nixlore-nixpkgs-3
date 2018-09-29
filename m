From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 13:30:04 +0000
Message-ID: <47519.c425645412@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#issuecomment-425645412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this update script (update-gemset.sh) to generate a new gemset:


```bash
  #!/usr/bin/env nix-shell
  #!nix-shell -p ruby.devEnv bash -i bash
  set -exu
  temp=$(mktemp -d)
  function finish {
    rm -rf "$temp"
  }
  trap finish EXIT
  NIXPKGS="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null && pwd )"/../../../..
  SRC=$(nix-build --no-out-link "$NIXPKGS" -A vagrant.src)
  tar -xvf "$SRC" -C "$temp"
  (cd "$temp"/vagrant-* && bundle && bundix .)
  cp "$temp"/vagrant-*/gemset.nix .
```
