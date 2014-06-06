From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Fri, 06 Jun 2014 15:50:06 +0000
Message-ID: <2837.c45352197@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45352197
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user is forcing all packages to replace occurrences of the old hash with the new hash, because he knows it will not break.
Let's say package X depends on package Y like this at build time:

```
if package Y has file $Y/F
  then write file $X/hasF
  else it writes $X/noF
```

By replacing the dependency like that, then $X/hasF might be present due to the previous version of Y, but not due to the replaced dependency.
That is, output $Y with X replaced is not the same output as it would be without brutally replacing the dependency.
Of course you know this can happen, but why isn't this a kind of impurity?

In the end we might just call it system.replaceDependencies?
