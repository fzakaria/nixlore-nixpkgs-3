From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] buildPythonPackage: always export `LANG=C.UTF-8`
Date: Fri, 15 Feb 2019 22:12:45 +0000
Message-ID: <55826.c464222343@nixpkgs.nixlore.dev>
In-Reply-To: <55826@nixpkgs.nixlore.dev>
References: <55826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55826#issuecomment-464222343
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-461748252 we also need to support this for the macOS stdenv as well or else we would break macOS support horrible (because `C.UTF-8` is not a valid locale there as well). It is probably just a simple patch. However I can not test it, since I don't have access to the hardware/software. If somebody wants to help me out on that, let me know. Also I would move this to stdenv actually since also other application can profit from that.
