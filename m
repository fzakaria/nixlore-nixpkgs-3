From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.0.1 -> 3.1.0
Date: Sat, 13 Oct 2018 14:49:29 +0000
Message-ID: <48314.c429548017@nixpkgs.nixlore.dev>
In-Reply-To: <48314@nixpkgs.nixlore.dev>
References: <48314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48314#issuecomment-429548017
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrahamcOfBorg build sonic-pi
>
> What do you mean by "didn't work on my system"?

I get this error message:
```
sonic-pi: include/boost/interprocess/segment_manager.hpp:861: void* boost::interprocess::segment_manager<CharType, MemoryAlgorithm, IndexType>::priv_generic_find(const CharT*, IndexType<boost::interprocess::ipcdetail::index_config<CharT, MemoryAlgorithm> >&, boost::interprocess::ipcdetail::in_place_interface&, boost::interprocess::segment_manager<CharType, MemoryAlgorithm, IndexType>::size_type&, boost::interprocess::ipcdetail::true_, bool) [with CharT = char; CharType = char; MemoryAlgorithm = boost::interprocess::rbtree_best_fit<boost::interprocess::mutex_family>; IndexType = boost::interprocess::iset_index; boost::interprocess::segment_manager<CharType, MemoryAlgorithm, IndexType>::size_type = long unsigned int; boost::interprocess::ipcdetail::true_ = boost::interprocess::ipcdetail::bool_<true>]: Assertion `(ctrl_data->m_value_bytes % table.size) == 0' failed.
/nix/store/fmna3rgrwwcdg6bpwgmi1y0ky1y158p9-sonic-pi-3.0.1/bin/.sonic-pi-wrapped: line 20:  2633 Aborted                 $DIR/../app/gui/qt/sonic-pi
```
Doesn't happen with 3.1.0
