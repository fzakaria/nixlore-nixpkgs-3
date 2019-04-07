From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Sun, 07 Apr 2019 04:52:42 +0000
Message-ID: <57939.c480559240@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-480559240
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas #58113 disables checks for cudatoolkit.  This gets cudatoolkit building successfully, but it appears that there are still some programs bundled with cudatoolkit that don't work when building on systems other than NixOS (like `cuda-gdb` as discussed above).

This issue could be closed, since cudatoolkit is now able to be built and installed on non-NixOS systems, but this issue could also be re-purposed for figuring out how to fix `cuda-gdb` on non-NixOS system (since I've included some debugging information above).
