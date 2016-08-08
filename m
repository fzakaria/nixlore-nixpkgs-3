From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: use libarchive lib from Nix
Date: Mon, 08 Aug 2016 17:09:09 +0000
Message-ID: <17597.c238303440@nixpkgs.nixlore.dev>
In-Reply-To: <17597@nixpkgs.nixlore.dev>
References: <17597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17597#issuecomment-238303440
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so that was the problem! I thought replacing the lib wouldn't matter since we replaced the executables, but I guess if the embedded lib is higher in the PATH then the nix libarchive vagrant will use the wrong one. Plus, I thought the use of the nix libarchive was hard-coded into the `bsdtar` executable. 

Either way, thanks for making this fix!
