From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Wed, 13 Apr 2016 15:23:48 +0000
Message-ID: <14144.c209507535@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-209507535
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Network access isn't allowed during local or hydra builds, right?

Right. If you're building in a chroot environment, then there's no network access.

The error

```
Error : .onLoad failed in loadNamespace() for 'packageName', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: error in running command
```

looks like the build tries to execute `which` but can't find it (because it's not listed in buildInputs).
