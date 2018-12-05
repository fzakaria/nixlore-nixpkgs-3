From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Wed, 05 Dec 2018 10:29:15 +0000
Message-ID: <44102.c444436907@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-444436907
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, since the plugins are separate outputs:
```
$ # unwrapped weechat:
$ nix-store -q --references $(nix-build --no-out-link -E 'with import <nixpkgs> {}; weechat.override { configure = null; }')
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27
/nix/store/2lqva6hahsbv8jzvrp8nzsxmx8cpvim6-gnutls-3.6.2
/nix/store/6rhi4s9wdi588kzdpwk9hqac4ngd2abc-libgpg-error-1.28
/nix/store/bv6znzsv2qkbcwwa251dx7n5dshz3nr3-zlib-1.2.11
/nix/store/8g099ikmrczsnpxqmb732qy9j7qsw8cf-curl-7.62.0
/nix/store/kxjqgrjavwjsmll50p4f6y0yxnak2pfj-libgcrypt-1.8.3
/nix/store/ricc07j1afdzlsagxz0cb949yj0dm8c6-aspell-0.60.6.1
/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1
/nix/store/1rzjrj68vlinv46in0ygv8xknajjqmsz-weechat-2.2
$ # python plugin, one of the outputs of the unwrapped weechat
$ nix-store -q --references $(nix-build --no-out-link -E 'with import <nixpkgs> {}; (weechat.override { configure = null; }).python')
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27
/nix/store/6qlyc5b20r861ljkgagr8hqwk4sb8x06-python-2.7.15
```
The python plugin isn't pulled in, thus python isn't either, unless it's referenced by the wrapper. This is why I took the wrapper approach, since it provides the benefits of both the binary cache and limited closure size. I'm still strongly in favour of making the changes you suggested with this PR in the first place as they improve the interface significantly.
