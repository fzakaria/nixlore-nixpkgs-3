From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "unpacking source archive" failures
Date: Mon, 26 Jan 2015 01:07:02 +0000
Message-ID: <5954.c71403642@nixpkgs.nixlore.dev>
In-Reply-To: <5954@nixpkgs.nixlore.dev>
References: <5954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5954#issuecomment-71403642
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the commit for reference:

https://github.com/NixOS/nixpkgs/commit/fc01353703426458d6990239936659ed3130d294

Here's where the problem lies:

``` diff
-      renamed="$TMPDIR/${baseNameOf url}"
+      renamed="$TMPDIR/$name"
```

I made that change because I thought it would make sense to allow for supplying a file extension for urls that do not have one (or have parameters or other nonsense at the end). I'll revert that change for now. The problem is that `fetchFromGithub` supplies its own name, and does not provide an extension.

Thank you for bringing this to my attention. I'll revert that part of the change, and hope that we can come up with a satisfying solution to that problem that I was trying solve at a later time - without breaking backwards compatibility.
