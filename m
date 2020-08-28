From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Fri, 28 Aug 2020 11:18:56 +0000
Message-ID: <29661.c682470601@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-682470601
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was much probably on a wrong track. 
Looking at the source code of the Cling Packaging Tool which is normally used for other Linuxes: https://github.com/root-project/cling/tree/master/tools/packaging , they do not seem to use the latest HEAD rev as I was naively trying to do.

Instead they use a special version: what is returned by an HttpRequest at https://raw.githubusercontent.com/root-project/cling/master/LastKnownGoodLLVMSVNRevision.txt - with the explicit name "Last Known Good LLVM Svn Revision"

It currently returns over the web: "release_50" , which most probably does not correspond to git HEAD revision of root-llvm.

As seen from the code of Cling Packaging Tool in the file `cpt.py`, I also probably have to mimic different steps seen here: https://github.com/root-project/cling/blob/master/tools/packaging/cpt.py#L188

Namely there are mention of Cling patches applied to llvm.

Gonna have a closer look at that.
