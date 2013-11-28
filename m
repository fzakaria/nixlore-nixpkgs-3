From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add robomongo, a GUI for exploring mongodb data and building queries.
Date: Thu, 28 Nov 2013 18:53:57 +0000
Message-ID: <1276.c29480715@nixpkgs.nixlore.dev>
In-Reply-To: <1276@nixpkgs.nixlore.dev>
References: <1276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1276#issuecomment-29480715
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended the commit to do the following:

Change version to stable 0.8.3
Remove custom build phase
Change build type to "release"
Remove postfixup phase
Fix meta description case
Add bzip2
Add comments to patch

Expression should be much cleaner/more correct now. Thanks for your help and patience @bjornfor in pointing out my mistakes. 

The only thing I am still confused about is why I had to remove "#include QCleanlooksStyle" in the patch to make the build succeed. Leaving the QCleanlooksStyle include failed with "file or directory not found QCleanlooksStyle" for which I was unable to find a cause/solution. The build succeeds and the program runs fine building with "#include QProxyStyle".
