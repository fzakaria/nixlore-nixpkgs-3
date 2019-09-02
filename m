From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:22:50 +0000
Message-ID: <67893.c527209740@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527209740
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe [#11434 (comment)](https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494928821) references some specific problem that this change solved ("any program that links to one of these libraries will load the one from the AMD drivers. This can result in horrible breakage") but I don't know the details, maybe @ambrop72 can clarify?

Whenever a driver ships with their own version of some library, e.g. llvm, which uses the same sonames as system libraries, if an application both links to a nixpkgs driver and uses the driver (possibly very indirectly), only one of the libraries will end up used, one thing will inevitably use the wrong version. This cannot be solved due to the design of Linux dynamic linking. However, if those driver-specific libraries end up in `LD_LIBRARY_PATH`, then **every program that links to such a conflicting library is affected**, not just programs that actually use the driver.

I understand the arguments about breaking things, but I think the simple solution of sticking with `LD_LIBRARY_PATH` is just too invasive, as it has potential to break every program, including those that do not use, or affect startup time. Therefore I still think this (or #67791) should go to 19.09 only and we fix the breakages on master. By the way could we have a meta bug to keep track of such breakages? I can assist fixing them.
