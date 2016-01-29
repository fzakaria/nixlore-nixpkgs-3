From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] NAnt
Date: Fri, 29 Jan 2016 21:39:51 +0000
Message-ID: <12682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12682
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds NAnt, a builder for dotnet projects.

There is two-step building process:
1) build NAnt with make (nant-bootstrapped)
2) build NAnt with NAnt

While the first step is ok, the second one throws errors.

One of the problem, `gmcs not found`, can be fixed by symlinking `mcs`. There is another way (e.g. see library Hyena), but this will require to patch every project which uses `gmcs`.

Another one is where I stumped. NAnt failed with message:
`
[resgen] Cannot open assembly '/nix/store/...-mono-4.0.4.1/lib/mono/2.0/resgen.exe': No such file or directory.
`
As far as I understand it can be fixed by providing MONO_GAC_PREFIX. But, indeed, there is no such file.
I compiled NAnt in a clean debian with no problem. There is `mono-complete` package that provides this executable image. Could it be a missing file in nix's `mono` package?

Seeking for advice, as I' not familiar with dotnet things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12682
base-commit: 2f105acba25e5cd038752fa812b02b5bbc995821
