From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] World of Goo!
Date: Thu, 18 Oct 2012 11:21:46 +0000
Message-ID: <159.c9560970@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159#issuecomment-9560970
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, I'm just writing again to share my searches about way of fetching files by a link which replies a webpage containing another temporary link (here is an example http://worldofgoo.com/dl2.php?lk=demo&filename=WorldOfGooDemo.1.41.tar.gz ). And also to make sure I wasn't misunderstood when saying that "the problem is that nix is using curl to fetch instead of wget".

The problem encountered here is not nix itself and choices to use curl but the fact that fetchurl does not seems to handle functionnaly this kind of situations. Which can be easily justified by the fact that it seems to be a quite rare issue.

This fact is not directly caused by the use of curl instead of wget as wget doesn't works recursively without a specific argument. It would probably be the same issue by using wget (not the same solutions possibilities).
As I am not a wget and curl power user, my assumptions after some searching is that only wget has an embedded functionnality allowing such kind of fetching.

To try to find the cleanest solution and because I don't blame the curl choice at all (there are probably good reasons for using it), I currently see these solutions: 
- Redefine the fetching phase of your package by using directly `wget -r -np -nd -H "${meta.homepage}dl2.php?lk=demo&filename=${pkgname}"` and maybe redefine the checksum test and extraction (depending of how nix works at this point).
- Implement a functionnality simmilar to the possibility to fetch a code via git but for recursive wget.
- Modify the nix code to introduce an option to search for url in the content returned of the first curl call. I'm not fully convinced about this one as my attemps and your current commit (which are using curl) splitted a part of the url.

I don't know how many times that kind of situations is present in the entire nixpkgs repository but the first solutions seems to be the simpliest one if it is a rare problem.
