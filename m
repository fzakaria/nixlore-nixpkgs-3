From: "jiridanek" <jiridanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sun, 12 Apr 2020 17:12:38 +0000
Message-ID: <85001.c612647350@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612647350
X-GitHub-Login: jiridanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look how Ubuntu does it. They have `/usr/lib/x86_64-linux-gnu/libruby-2.7.so`, that is, they drop the patch version number from filename. Doing that would only complicate things in nixpkgs and it would not help anything, so no need to follow them exactly. https://packages.ubuntu.com/focal/amd64/ruby2.7-dev/filelist
