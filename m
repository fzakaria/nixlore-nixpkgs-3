From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid problematic test case of llvm6 on Android
Date: Sun, 24 Feb 2019 01:55:53 +0000
Message-ID: <56272.c466725681@nixpkgs.nixlore.dev>
In-Reply-To: <56272@nixpkgs.nixlore.dev>
References: <56272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56272#issuecomment-466725681
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay to me. But the fact we even have to rebuild llvm at all for android is a problem. Llvm is built for every backend it supports so we should be able to use the llvm from the binary cache.
