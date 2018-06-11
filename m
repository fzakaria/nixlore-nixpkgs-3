From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-go: 0.0.20180519 -> 0.0.20180531
Date: Mon, 11 Jun 2018 01:07:48 +0000
Message-ID: <41735.c396097279@nixpkgs.nixlore.dev>
In-Reply-To: <41735@nixpkgs.nixlore.dev>
References: <41735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41735#issuecomment-396097279
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   postPatch = ''
     # Replace local imports so that go tools do not trip on them
     find . -name '*.go' -exec sed -i '/import (/,/)/s@"./@"${goPackagePath}/@' {} \;
   '';
```

This block should be removed, as it's no longer needed.

Considering the history of this .nix, I'd suggest you go through it line by line and be sure it's correct.
