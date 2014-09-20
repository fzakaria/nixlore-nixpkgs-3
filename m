From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 09:26:52 +0000
Message-ID: <4133.c56262244@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56262244
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We normally approach this issue by having multiple versions of the same library in separate attributes, i.e.

```
libfoo_1_2_3 = ...
libfoo_1_3 = ...
libfoo = libfoo_1_3 # latest version
```

Packages that depend on `libfoo` always get the latest version. In case that latest version won't build, however, then we override `libfoo = libfoo_1_2_3` in the context of those packages that have the limitation.

The style you've used above is very different, because you've placed the know-how about which packages can use the latest `lablgtk` and which ones cannot with _labgtk_ instead of locating that logic with those packages that have or don't have such restrictions. I.e. your `lablgtk` attribute has know-how about the packages that depend on it. That doesn't feel right.
