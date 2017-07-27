From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Thu, 27 Jul 2017 22:26:01 +0000
Message-ID: <27657.c318503841@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318503841
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, could we remove the `exec`?

```diff
-exec @prog@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
+@prog@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
```

Then the true `ld.gold` will appear as a child of the wrapper in ps and htop, which makes debugging and measuring much easier, and lets us trivially notice if we accidentally regress the time in the wrapper in the future.

With the current `exec`, the extra time spent in the wrapper is indistinguishable from the time spent in the actual linker.
