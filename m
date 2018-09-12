From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Wed, 12 Sep 2018 22:32:07 +0000
Message-ID: <46578.c420819966@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-420819966
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, the build is passing compiler specific flags to ld like I thought. `-Wl` is a compiler flag to specify extra flags to pass to the linker. Could you rephrase the comment to avoid confusion.

That should be, so using `LD=cc` basically turns the incorrect usage into the first variant.

```sh
$CC -Wl,-soname,libndtypes.so.0 ...
# or
$LD -soname libndtypes.so.0 ...
```

Might be worth creating an upstream issue.
