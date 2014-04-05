From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Sat, 05 Apr 2014 17:11:38 +0000
Message-ID: <1830.c39644489@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-39644489
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is because you want to use the clang wrapper. From `all-packages.nix`:

> clang = wrapClang llvmPackages.clang;

Can you try that and verify whether it's working properly?
