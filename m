From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p11-kit: 0.23.14 -> 0.23.15
Date: Sun, 07 Apr 2019 19:40:56 +0000
Message-ID: <54750.r223598069@nixpkgs.nixlore.dev>
In-Reply-To: <54750@nixpkgs.nixlore.dev>
References: <54750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54750#pullrequestreview-223598069
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue due to updates to citrix_receiver being EOL’d (nixpkgs: d4a570ad573484e887f92b48835745ff337c0a46 ). I suspect p11-kit is good, but reverse dependencies are failing due to deprecated versions of citrix_receiver.

nix-review pr 54750 -c commit -p p11-kit -p tlspool is successful, but nix-review pr 54750 -c merge -p p11-kit -p tlspool fails due to:
```
error: Unsupported citrix_receiver version: 13.8.0
(use '--show-trace' to show detailed location information)
nix eval --json (import /nix/store/0gabypl11hzc11pj1ipq2rrdsb5k1xdc-nix-review-2.0.0/lib/python3.7/site-packages/nix_review/nix/evalAttrs.nix /tmp/tmptoszccqo) failed to run, /tmp/tmptoszccqo was stored inspection
https://github.com/NixOS/nixpkgs/pull/54750 failed to build
```
