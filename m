From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Thu, 19 Dec 2019 01:29:10 +0000
Message-ID: <75676.c567289105@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567289105
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa another issue: This makes a difference for `python27Packages.Babel` (still having `glibcLocales` in):

```diff
-    export LC_ALL="C.UTF-8"
+    export LC_ALL=C.UTF-8
```

The former fails (with the usual error), the latter succeeds.

Why is that? I thought these should be equivalent in bash.
