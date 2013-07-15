From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Update to 2.8.11.2
Date: Mon, 15 Jul 2013 16:13:00 +0000
Message-ID: <758.c20980630@nixpkgs.nixlore.dev>
In-Reply-To: <758@nixpkgs.nixlore.dev>
References: <758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/758#issuecomment-20980630
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to create a new patch from scratch, that's why it contains a lot of differences. CMake developers has rewritten the files (Modules/Platform/Linux.cmake and Modules/Platform/UnixPaths.cmake) to comply to their coding style requirements and a lot of elements has switched from upper to lower case.

Also, the previous patch partially consisted of commenting some instructions mixed with line removals whereas mine is directlty removing them in order to avoid useless evaluations and parsing in resulting files.

The only whitespaces changes made by myself (not resulting of the cmake source code update) are due to the resulting indentation correction caused by the removal of a parent condition.

If there is a problem with the fact that I preferred a line removal over commenting it, I can also rewrite this patch to comply with.
