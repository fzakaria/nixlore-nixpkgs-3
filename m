From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: don't use default /lib64/ when searching for libs
Date: Sat, 09 May 2015 12:57:20 +0000
Message-ID: <7698.c100479645@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100479645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General note: I'm a bit anxious from everyone putting in lots of references like `${zlib}/lib/libz.so`. At the very least it makes things fragile when splitting packages into multiple outputs. I would think we have pkg-config, libtool, and whatever else to do library and header searches for us. If they don't work (e.g. with cmake), we should fix those tools instead of "hard"-coding similar paths.
