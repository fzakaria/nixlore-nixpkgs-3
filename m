From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.2.1 -> 0.2.2
Date: Mon, 15 Jul 2019 19:49:28 +0000
Message-ID: <64293.c511543899@nixpkgs.nixlore.dev>
In-Reply-To: <64293@nixpkgs.nixlore.dev>
References: <64293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64293#issuecomment-511543899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would have the disadvantage of having to use autotools during the build.

In any case, it seems we have to make a libyaml rebuild (not too bad, ~3k together).  I suggest to just use the "new" tarball:
```diff
-    sha256 = "1karpcfgacgppa82wm2drcfn2kb6q2wqfykf5nrhy20sci2i2a3q";
+    sha256 = "4a9100ab61047fd9bd395bcef3ce5403365cafd55c1e0d0299cde14958e47be9";
```
as the tarball seems OK to me and pyyaml tests also pass with it.  What do you think?
