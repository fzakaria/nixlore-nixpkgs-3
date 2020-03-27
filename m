From: "phadej" <phadej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages wrapper does not work with ghc-8.10.1
Date: Fri, 27 Mar 2020 10:00:41 +0000
Message-ID: <79441.c604914905@nixpkgs.nixlore.dev>
In-Reply-To: <79441@nixpkgs.nixlore.dev>
References: <79441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79441#issuecomment-604914905
X-GitHub-Login: phadej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar the regression is that 8.8.3 says 

```
 you don't have permission to modify this file
```

but 8.10.1 fails with weird error

```
hLock: invalid argument (Bad file descriptor)
```

---

EDIT: "neither work", but 8.8.3 at least tells you why.
