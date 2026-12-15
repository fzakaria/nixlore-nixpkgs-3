From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leancrypto: fix status JSON and cert generator tests
Date: Tue, 15 Dec 2026 05:31:35 +0000
Message-ID: <602622.c7724720893@nixpkgs.nixlore.dev>
In-Reply-To: <602622@nixpkgs.nixlore.dev>
References: <602622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602622#issuecomment-7724720893
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215053135.zrUIJUfFHo49UGzrNjQV_egMVJseOCQwpV-9F5Mq2RU@z>

> This isn't meant to fix the darwin failure, right?

It should. `leancrypto:Status JSON` was [skipped](https://github.com/smuellerDD/leancrypto/blob/4b320d5b9d21714852284d1b9455b63d550835a8/internal/tests/status_tester_json.sh#L26-L29) on linux and [failed on darwin](https://hydra.nixos.org/log/ifj6ypap2d79qi6808lg8w22vkgi773z-leancrypto-1.9.1.drv#:~:text=%2Fnix%2Fvar%2Fnix%2Fbuilds%2Fnix%2D32383%2D2247063862%2Fsource%2Finternal%2Ftests%2Fstatus%5Ftester%5Fjson%2Esh%3A%20line%2092%3A%20jq%3A%20command%20not%20found). It wasn't skipped on darwin because `/usr/bin/jq` is exposed to the sandbox.
