From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Tue, 09 Apr 2019 23:36:14 +0000
Message-ID: <59231.rc273743654@nixpkgs.nixlore.dev>
In-Reply-To: <59231.rc273707218@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev> <59231.rc273707218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#discussion_r273743654
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -50,7 +50,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    nativeBuildInputs = with pythonPackages; [ sphinx texinfo ];
>  
> -  buildInputs = with pythonPackages; [ unzip numpy mock ];
> +  buildInputs = with pythonPackages; [ unzip mock wheel ];

> wheel seems to only be used in misc/coding_tools/graph-deps.py, which looks like a script to graph dependencies while developing on tahoe-lafs itself - I guess we don't need it either, at least I could run the tests without it, didn't try to run it myself :-)

I found that the build fails without the wheel dependency.  I don't claim to understand why.  I guess some part of the nix python toolchain is trying to build a wheel.  Maybe only on aarch64?  I put part of the error message into the commit message.  I can reproduce it completely if that would be helpful.

> The provisioning/reliability pages were removed from the main client's web interface, and moved into a standalone web-based tool. Use the > run.py script in misc/operations_helpers/provisioning/ to access them.

Bleh, I looked all over for a numpy dependency but I guess not really _all_ over...  I've never used this tool or heard of anyone using this tool.  I don't see any evidence in default.nix that anything in misc is included in the output.  So ... I think it doesn't matter?  But I don't have a working install at the moment to verify against.
