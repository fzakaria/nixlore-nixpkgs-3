From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures - Darwin edition
Date: Thu, 22 Mar 2018 18:44:28 +0000
Message-ID: <36454.c375416627@nixpkgs.nixlore.dev>
In-Reply-To: <36454@nixpkgs.nixlore.dev>
References: <36454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36454#issuecomment-375416627
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still got a few evaluation errors left:
Here's the list ordered by how many packages are affected by the respective package not evaluating:
```
nix-shell --pure -p curl go-pup --run "curl -k -s https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-18.03-darwin#tabs-errors | pup pre | grep 'not supported' | sort | uniq -c | sort -h"
```
