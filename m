From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: auto-patchelf could not satisfy dependency
Date: Sat, 26 Dec 2026 06:09:51 +0000
Message-ID: <607528.c8086257073@nixpkgs.nixlore.dev>
In-Reply-To: <607528@nixpkgs.nixlore.dev>
References: <607528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607528#issuecomment-8086257073
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that is a version mismatch problem
my solution:
```
    (qq.overrideAttrs (old: {
      buildInputs = (old.buildInputs or [ ]) ++ [ nettle_3 ];
    }))
```
