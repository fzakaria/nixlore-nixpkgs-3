From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: don't use default /lib64/ when searching for libs
Date: Sat, 09 May 2015 15:16:47 +0000
Message-ID: <7698.c100504536@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100504536
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KaiSforza Part of the nix derivation for cmake is to do automatically remove all references to impure paths in the CMakeLists.txt files, so that part shouldn't be an issue. I think the problem is that impure paths are still baked pretty deeply into CMake itself, so it's hard to fish out all the places where they pop up.
