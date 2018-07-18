From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Wed, 18 Jul 2018 19:25:34 +0000
Message-ID: <43755.c406046165@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406046165
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packageOverrides` is to override the package set from outside of it. Overlays are considered the superior solution and it is thus replacing it.

In this case, what is needed is a new scope. All the sub package sets use this as well, see e.g. Qt5:
```
libsForQt59 = lib.makeScope qt59.newScope mkLibsForQt5;
```

In order to make it possible to modify some of the Sage-specific overrides, one could offer this package set and allow a `self: super: {}`. See e.g. the Python package set.
