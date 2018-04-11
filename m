From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Wed, 11 Apr 2018 20:56:55 +0000
Message-ID: <38632.c380593046@nixpkgs.nixlore.dev>
In-Reply-To: <38632@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#issuecomment-380593046
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 I fixed some things in the script, but the next problem is `stdenv.cc.cc.lib` isn't a `propagatedBuildInput` as it should be, yet another case of building libraries with compilers causing problems. I really want to just fix those GCC derivations, but the expedient thing to do is to hack that in here somehow.
