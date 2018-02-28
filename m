From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 4.0.2 -> 5.0.0
Date: Wed, 28 Feb 2018 02:39:54 +0000
Message-ID: <35943.c369101742@nixpkgs.nixlore.dev>
In-Reply-To: <35943@nixpkgs.nixlore.dev>
References: <35943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35943#issuecomment-369101742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35943&attempt_id=d5c0ab79-8eb7-4cd6-8f99-07ce9c929572)

Partial log (click to expand)
```
      typeinfo for tbb::interface9::internal::start_for<tbb::blocked_range<unsigned long>, openvdb::v5_0::tree::Tree<openvdb::v5_0::tree::RootNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u>, 5u> > >::DeallocateNodes<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u>, 5u> >, tbb::auto_partitioner const> in openvdb.o
      typeinfo for tbb::interface9::internal::start_for<tbb::blocked_range<unsigned int>, openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u>, 5u>::DeepCopy<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u>, 5u> >, tbb::auto_partitioner const> in openvdb.o
      typeinfo for tbb::interface9::internal::start_for<tbb::blocked_range<unsigned int>, openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u>::DeepCopy<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<bool, 3u>, 4u> >, tbb::auto_partitioner const> in openvdb.o
      typeinfo for tbb::interface9::internal::start_for<tbb::blocked_range<unsigned long>, openvdb::v5_0::tree::Tree<openvdb::v5_0::tree::RootNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::InternalNode<openvdb::v5_0::tree::LeafNode<openvdb::v5_0::ValueMask, 3u>, 4u>, 5u> > >::DeallocateNodes<openvdb::v5_0::tree::LeafNode<openvdb::v5_0::ValueMask, 3u> >, tbb::auto_partitioner const> in openvdb.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:749: libopenvdb.5.0.0.dylib] Error 1
builder for '/nix/store/9k7s9ij2jvl2jwmh74zw8ci0p6w6q8yd-openvdb-5.0.0.drv' failed with exit code 2
error: build of '/nix/store/9k7s9ij2jvl2jwmh74zw8ci0p6w6q8yd-openvdb-5.0.0.drv' failed
```
