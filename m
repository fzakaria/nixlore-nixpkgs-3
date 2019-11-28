From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: remove python2
Date: Thu, 28 Nov 2019 12:32:09 +0000
Message-ID: <74359.c559477224@nixpkgs.nixlore.dev>
In-Reply-To: <74359@nixpkgs.nixlore.dev>
References: <74359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74359#issuecomment-559477224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, this reduced my system from 171 boxes to 148:

![old](https://user-images.githubusercontent.com/705123/69806275-d0b49c80-11e2-11ea-966e-55dc9ac186ad.png)

![new](https://user-images.githubusercontent.com/705123/69806359-f641a600-11e2-11ea-893a-599811e3f303.png)

Drv tool
Based on <https://github.com/NixOS/nix/issues/1918#issuecomment-444110195>
```bash
#!/usr/bin/env nix-shell
#!nix-shell -p graphviz -p python3.pkgs.xdot -i bash

if (( $# != 2 )); then
    echo "usage: locate.sh <parent> <child>"
    exit 1
fi

if [[ "$1" =~ \.drv$ ]]; then
    parent=$1
else
    parent=$(nix-instantiate '<nixpkgs>' -A "$1")
fi

if [[ "$2" =~ \.drv$ ]]; then
    child=$2
else
    child=$(nix-instantiate '<nixpkgs>' -A "$2")
fi

nix-store -q --graph "$parent" | dijkstra -da "$child" | gvpr -c 'N[dist>1000.0]{delete(NULL, $)}' | xdot -

```
