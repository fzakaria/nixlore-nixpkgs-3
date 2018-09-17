From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 18:54:15 +0000
Message-ID: <46773.c422129595@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422129595
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah `CMAKE_SYSTEM_*` looks like Autoconf's and our host platform, and `CMAKE_HOST_SYSTEM_*` looks like Autoconf's and our build platform. If I understand https://gitlab.kitware.com/cmake/community/wikis/doc/cmake/CrossCompiling correctly, those two might have the same structure, though they only spell it out explicitly for `*_NAME`.
