From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discount: new package
Date: Sat, 11 Oct 2014 21:06:00 +0000
Message-ID: <4462.c58764519@nixpkgs.nixlore.dev>
In-Reply-To: <4462@nixpkgs.nixlore.dev>
References: <4462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4462#issuecomment-58764519
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the patch, the configure script can't find "tr" during an early phase of configuration (before parsing arguments). I tried to patch out that search, but broke something else in the process, and found that this worked fine instead. The patch merely replaces a hard-coded default list of paths to search for executables with $PATH.

I'll add myself as a maintainer for this and  #4461 before they get merged.
