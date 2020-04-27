From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk8 compile statically
Date: Mon, 27 Apr 2020 18:26:24 +0000
Message-ID: <85902.c620154721@nixpkgs.nixlore.dev>
In-Reply-To: <85902@nixpkgs.nixlore.dev>
References: <85902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85902#issuecomment-620154721
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've discovered the reason: https://github.com/oracle/graal/issues/1755#issuecomment-542590772

```
 a JDK built with --enable-static-build=yes should not even run. In any case, when building a labsjdk binary, we actually build the JDK twice. First with --enable-static-build=yes and then with --enable-static-build=no. The .a files from the first build are preserved and then overlayed on the result of the second built.
```

PR ready for review (description is modified above)
