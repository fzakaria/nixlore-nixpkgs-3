From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Sun, 01 Mar 2020 04:02:12 +0000
Message-ID: <81365.c593050535@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593050535
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

I was able to rebase this branch on `nixos-19.09` and run the `https-dns-proxy` service. However, it did not work out of the box (DNS queries made by, for example, `dig @127.0.0.1 -p 5053 github.com` timed out).

Turns out this is because I don't have IPv6 connectivity on my machine, and `https-dns-proxy` only tries to use an IPv6 address for doing upstream queries, unless instructed otherwise.

I think that `-4` needs to be added to `https-dns-proxy` options unless `networking.enableIPv6` is true. This can be accomplished by adding `https-dns-proxy`'s own `enableIPv6` option which defaults to `networking.enableIPv6`.

Once I added `-4` to `extraArgs`, DNS resolution worked for me.
