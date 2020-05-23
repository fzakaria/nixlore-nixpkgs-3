From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Sat, 23 May 2020 14:29:08 +0000
Message-ID: <62671.c633064794@nixpkgs.nixlore.dev>
In-Reply-To: <62671@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#issuecomment-633064794
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I meant
```
  } // listToAttrs (flip concatMap (filter (i: i.proxyARP) interfaces)
        (i: forEach [ "4" "6" ] (v: nameValuePair "net.ipv${v}.conf.${replaceChars ["."] ["/"] i.name}.proxy_${if i == "4" then "arp" else "ndp"}" true)))
```
but maybe what you wrote is more readable.

I tested the PR, works fine, sets `proxy_arp` and `proxy_ndp` sysctls to `1`.

@flokli could you take a look? Thank you!
