From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspace: 0.11.1 -> 0.14.0
Date: Mon, 04 May 2020 17:34:08 +0000
Message-ID: <62300.c623601134@nixpkgs.nixlore.dev>
In-Reply-To: <62300@nixpkgs.nixlore.dev>
References: <62300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62300#issuecomment-623601134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :) I rebased this branch on my local copy, but I'm now unable to successfully compile the package, presumably due to an upgrade of `freeimage`. I'm facing the following error at the end of the build (linking stage):
```
ld: libfreeimage.so: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::basic_stringstream()@GLIBCXX_3.4.26'
```
I came across [this thread](https://www.neuron.yale.edu/phpBB/viewtopic.php?t=3880), where it is suggested to set `CXXFLAGS='-D_GLIBCXX_USE_CXX11_ABI=0'`. I tried to enforce this flag by various means without any success.

Any clue?
