From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Thu, 28 May 2020 16:06:25 +0000
Message-ID: <87726.c635442383@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-635442383
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I cannot really see why, I think the shebang patch broke this. :microscope: 

yes, of course :facepalm: -- the shebang is missing afterwards...

OK, now it's failing again with:
```
Found files in the bazel distribution with illegal shebangs.
Replace those by explicit Nix store paths.
Python scripts should not use `bin/env python' but the Python interpreter's store path.
builder for '/nix/store/vjxchkqlpz84d35wll1js3d1l0c6qgi4-bazel-test-shebangs.drv' failed with exit code 1
```
Probably because the "bin/env python" string is still to be found inside class file although the variable is never used -- my idea was that the compiler would remove it completely.
