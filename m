From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Thu, 28 Mar 2019 17:47:49 +0000
Message-ID: <57936.c477702994@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477702994
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, maybe I wasn't clear in my first post, because I'm not sure I get it.

Nix runs in parallel on $NIX_BUILD_CORES cores, by launching multiple processes. Rustc also tries to runs in parallel. Let's say we set NIX_BUILD_CORES to the number of cores on the machine.

They don't know about each other, so they will both try to use all cores available on the machine, by launching a quadratic number of jobs. But if we let one of them deal with it completely, we could get a more optimal number of jobs:

- if we allowed Nix to run on only one core, and Rustc on N cores, we would be using N cores sometimes, and 1 core often (especially when Rustc starts and finishes).

- If we allowed Nix to deal with everything, and ran Rustc on 1 core each time, Nix would spawn N instances of "1-core `rustc`s". Maybe the final step would not utilise all the available cores (which happens to me in practice), but that final step usually takes a negligible fraction of the total time for me.

However, allowing both Nix and Rustc to start N jobs does result in machine hanging, crazy memory usage filling all the swap+memory, etc. That *has* happened to me many times, and is the reason why I changed that setting from "all available cores on both" to "all available cores on Nix, 1 on Rustc". My builds now run in parallel, and much much faster than with the previous quadratic strategy, because they don't fill the memory, and don't spend their whole time in context switches.
