From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Wed, 24 Apr 2013 09:25:41 +0000
Message-ID: <310.c16916364@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-16916364
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I's subjective, of course, but code like

```
foo_1_0 = callPackage ../foo/bar { version = "1.0"; sha256 = "abcdef"; };
foo_2_0 = callPackage ../foo/bar { version = "2.0"; sha256 = "fedcba"; };
foo_2_1 = callPackage ../foo/bar { version = "2.1"; sha256 = "123456"; };
```

doesn't look ugly to me at all. I think that's a clear and precise description of the intended outcome.
