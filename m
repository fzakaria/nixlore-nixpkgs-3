From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Tue, 04 Feb 2020 05:55:58 +0000
Message-ID: <75827.c581755129@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-581755129
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like a lot of failures are related to `-fpermissive`. I forgot the exact steps, but you can lower it from an error to a warning.

These come from incompatibility with gcc 9 (see the PyTorch bug mentioned above), until they release a new version with the fix, PyTorch can only be compiled with gcc < 9. It should work fine in the CUDA case due to `CC` being set for CUDA.
