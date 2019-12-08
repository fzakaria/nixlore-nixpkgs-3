From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.18.1 -> 1.19.0
Date: Sun, 08 Dec 2019 11:28:03 +0000
Message-ID: <75173.c562937360@nixpkgs.nixlore.dev>
In-Reply-To: <75173@nixpkgs.nixlore.dev>
References: <75173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75173#issuecomment-562937360
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit `nixosTests.netdata: add a sleep before testing` fixed this error
```
netdata: waiting for success: curl -s http://localhost:19999/api/v1/data\?chart=users.preads | jq -e '[.data[range(10)][.labels | indices("root")[0]]] | add | . > 0'
netdata # parse error: Invalid numeric literal at line 1, column 6
```
