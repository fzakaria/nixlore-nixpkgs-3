From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost 1.55: Add Boost.MPI (optional)
Date: Mon, 03 Nov 2014 10:31:07 +0000
Message-ID: <4800.c61460265@nixpkgs.nixlore.dev>
In-Reply-To: <4800@nixpkgs.nixlore.dev>
References: <4800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4800#issuecomment-61460265
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Thanks for the heads-up. [Like so?](https://github.com/aherrmann/nixpkgs/commit/0ff8a2238d0e5517e330125ca851cb6db226a9b4)

Am I missing something, or are you not forwarding the arguments to `generic.nix`? At least the following override has no effect:

```
  boostMpi = pkgs.boost155.override { mpi = pkgs.openmpi; enableMPI = true; };
```

But with [this patch](https://github.com/aherrmann/nixpkgs/commit/26a188d443b8ae2b7cef6ac2445b34b959758b58) it works.
