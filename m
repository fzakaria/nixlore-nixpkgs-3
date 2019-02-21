From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 20:31:02 +0000
Message-ID: <55998.c466154824@nixpkgs.nixlore.dev>
In-Reply-To: <55998@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#issuecomment-466154824
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok let's get this into master for now before the branch off. It's important to update the packages to the new versions and all the other changes make everything much more resilient.

The dmd problem with the "-run" parameter on macOS is not understood yet but I disabled the failing tests for now to get a working build and this situation is better than what is currently in master.
I was able to reproduce that I can not successfully build revisions to which there are packages on hydra from master. So it has something to do with the machine.
I will analyse the problem further and open a PR or issue depending on the outcome and link back to this PR as well.
As I did not include the error message here yet here it is:

```
/var/tmp/dmd_runWK6b1G: Permission denied
core.thread.ThreadError@core/thread.d(3197): Unable to load thread state
```

It happens when dmd is used with the _-run_ parameter which compiles, links and runs the program without leaving any files on the machine. As it is not used as heavily and not needed at all for building other packages it's not a blocker.
