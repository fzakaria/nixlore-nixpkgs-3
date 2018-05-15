From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Tue, 15 May 2018 10:04:20 +0000
Message-ID: <40525.c389113858@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389113858
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes the /usr/bin/env replacement is still necessary. The build is currently failing with:

> Executing genrule //src:embedded_tools; 0s local
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: bazel-out/host/bin/src/create_embedded_tools: /usr/bin/env: bad interpreter: No such file or directory

Note that is might not be the case on your local host if build sandboxing is turned off.
