From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionAtLeast chokes on nix version "2.3pre..."
Date: Mon, 09 Dec 2019 20:21:48 +0000
Message-ID: <75149.c563419796@nixpkgs.nixlore.dev>
In-Reply-To: <75149@nixpkgs.nixlore.dev>
References: <75149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75149#issuecomment-563419796
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is expected, with the idea that you should always upgrade from 2.3pre to 2.3, so it is "before". See:

https://github.com/NixOS/nix/blob/6924bdf2bf8f50f2e6ec5d490571594450aba13a/src/libexpr/names.cc#L73

and

https://github.com/NixOS/nix/blob/6924bdf2bf8f50f2e6ec5d490571594450aba13a/tests/lang/eval-okay-versions.nix#L33
