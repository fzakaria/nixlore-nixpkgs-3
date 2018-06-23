From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 01:49:05 +0000
Message-ID: <42409.c399621809@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399621809
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sha256 issue:
```
nix-build . -A libtorrentRasterbar     
warning: Nix search path entry '/home/okina/.nix-defexpr/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/1nh4aakzz3ykxf63gi23jscvk9pzp2sq-64d6b4900448097b0157abb328621dd211e2947d.patch.drv
  /nix/store/i7jfadsgb649zlinxg6rx87wwqa9lynj-libtorrent-rasterbar-1.1.7.drv
building '/nix/store/1nh4aakzz3ykxf63gi23jscvk9pzp2sq-64d6b4900448097b0157abb328621dd211e2947d.patch.drv'...

trying https://github.com/arvidn/libtorrent/commit/64d6b4900448097b0157abb328621dd211e2947d.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   902    0   902    0     0   3256      0 --:--:-- --:--:-- --:--:--  3256
fixed-output derivation produced path '/nix/store/rkbvi0pdpqzsfksazas2dk52dn8s1ixh-64d6b4900448097b0157abb328621dd211e2947d.patch' with sha256 hash '1bdv0icqzbg1il60sckcly4y22lkdbkkwdjadwdzxv7cdj586bzd' instead of the expected hash '0d4h0g129rsgm8xikybxypgv6nnya7ap7kskl7q78p4h6y2a0fhc'
cannot build derivation '/nix/store/i7jfadsgb649zlinxg6rx87wwqa9lynj-libtorrent-rasterbar-1.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i7jfadsgb649zlinxg6rx87wwqa9lynj-libtorrent-rasterbar-1.1.7.drv' failed
```

For the Boost issue:
```
CXX      ../ed25519/src/add_scalar.lo
  CXX      ../ed25519/src/fe.lo
  CXX      ../ed25519/src/ge.lo
  CXX      ../ed25519/src/key_exchange.lo
kademlia/routing_table.cpp: In member function 'libtorrent::dht::routing_table::add_node_status_t libtorrent::dht::routing_table::add_node_impl(libtorrent::dht::node_entry)':
kademlia/routing_table.cpp:716:33: error: 'next' is not a member of 'boost'
  bool const can_split = (boost::next(i) == m_buckets.end()
                                 ^~~~
kademlia/routing_table.cpp:716:33: note: suggested alternative: 'get'
  bool const can_split = (boost::next(i) == m_buckets.end()
                                 ^~~~
                                 get
kademlia/routing_table.cpp:719:40: error: 'prior' is not a member of 'boost'
   && (i == m_buckets.begin() || boost::prior(i)->live_nodes.size() > 1);
                                        ^~~~~
kademlia/routing_table.cpp:907:7: error: in argument to unary !
  if (!can_split)
       ^~~~~~~~~
  CXX      ../ed25519/src/keypair.lo
  CXX      ../ed25519/src/sc.lo
  CXX      ../ed25519/src/seed.lo
  CXX      ../ed25519/src/sha512.lo
make[1]: *** [Makefile:1038: kademlia/routing_table.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/libtorrent-libtorrent-1_1_7/src'
make: *** [Makefile:620: all-recursive] Error 1
builder for '/nix/store/0djb1zv8cc3ck2ccggbpvlxv4faq772a-libtorrent-rasterbar-1.1.7.drv' failed with exit code 2
error: build of '/nix/store/0djb1zv8cc3ck2ccggbpvlxv4faq772a-libtorrent-rasterbar-1.1.7.drv' failed
```
