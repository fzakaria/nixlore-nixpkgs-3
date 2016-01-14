From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: patch memory leak
Date: Thu, 14 Jan 2016 05:46:18 +0000
Message-ID: <12374.c171537622@nixpkgs.nixlore.dev>
In-Reply-To: <12374@nixpkgs.nixlore.dev>
References: <12374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12374#issuecomment-171537622
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis is complaining about a wrong hash for the patch:

```
trying https://github.com/akrennmair/newsbeuter/commit/cdacfbde9fe3ae2489fc96d35dfb7d263ab03f50.patch

output path ‘/nix/store/7i17b7ds73j4bkay5d4nx425apsbpkwx-cdacfbde9fe3ae2489fc96d35dfb7d263ab03f50.patch’ should have sha256 hash ‘1qi71w893llrknrm0vbxlc1bpvxlqgbs3b23a4cwv53j1vf0qz0x’, instead has ‘1lhvn63cqjpikwsr6zzndb1p5y140vvphlg85fazwx4xpzd856d9’
```

but it is building fine locally and, `nix-prefetch-url` give the right hash

```
nix-prefetch-url https://github.com/akrennmair/newsbeuter/commit/cdacfbde9fe3ae2489fc96d35dfb7d263ab03f50.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2654    0  2654    0     0   2697      0 --:--:-- --:--:-- --:--:--  2697
path is ‘/nix/store/7i17b7ds73j4bkay5d4nx425apsbpkwx-cdacfbde9fe3ae2489fc96d35dfb7d263ab03f50.patch’
1qi71w893llrknrm0vbxlc1bpvxlqgbs3b23a4cwv53j1vf0qz0x
```

Am I missing something or is it just a Travis problem?
