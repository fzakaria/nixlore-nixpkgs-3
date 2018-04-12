From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Thu, 12 Apr 2018 19:56:56 +0000
Message-ID: <38632.c380925946@nixpkgs.nixlore.dev>
In-Reply-To: <38632@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#issuecomment-380925946
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I think I know the solution now! We go *backwards* from `-L...` in `NIX_LDFLAGS` to such a path and then use that. That should work by definition: iff the DLL can be found by the linker, can we make the symlink.
