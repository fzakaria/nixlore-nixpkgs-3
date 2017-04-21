From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethrun: init at 0.1.0
Date: Fri, 21 Apr 2017 10:17:31 +0000
Message-ID: <24819.c296153451@nixpkgs.nixlore.dev>
In-Reply-To: <24819@nixpkgs.nixlore.dev>
References: <24819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24819#issuecomment-296153451
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbrock They should work in the sandbox just fine. Nix does allow network access to derivations that specify the output hash beforehand (called fixed output derivations), which the fetch-deps derivation for rust packages does (this is why you get the "hash not deterministic" problem in the first case).

Did you build this against the `master` nixpkgs version? You can use this command to ensure that we both build exactly the same thing:
```
$  nix-build -I nixpkgs=https://github.com/dbrock/nixpkgs/archive/881595ac0325a5622aa02e1d078e98b450fa4496.tar.gz -E '(import <nixpkgs> { config = {}; }).ethrun'
```
