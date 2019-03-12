From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Tue, 12 Mar 2019 18:45:47 +0000
Message-ID: <56922.c472132840@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472132840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit adds tests, I adapted the test set already used by nsd.

- server on 192.168.0.1/24 and fd00::1/64
  - knotd binds against IPv4 and IPv6 wildcards
  - provides the `example.com` and `sub.example.com` zones
  - `sub.example.com` is delegated in `example.com` to itself
- client on 192.168.0.2/24 and fd00::2/64
  - interrogates knotd on IPv4 and IPv6 using khost
    - tests for missing A and AAAA
    - tests for SOA, NS, A and AAA
