From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 10:53:12 +0000
Message-ID: <58147.c478234495@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478234495
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through the comments I see a bunch of mostly unrelated comments and I see a bunch of unrelated issues that's probably confusion.

Firstly sandboxing is currently not fully functional on darwin and not enabled by default, I have been spending some time to get it back on track but it's not a requirement for merge requests. Hydra and ofborg are 2 different things. Hydra only builds reviewed changes and these will be pushed to the cache eg. https://hydra.nixos.org/job/nixpkgs/trunk/bazel.x86_64-darwin, while ofborg runs for merge requests and uses different hardware. I enabled partial darwin sandboxing there to get an overview of what still needs fixing, like this case.

There are also some functional differences between sandboxing on linux vs darwin.
- `/tmp` is global and not namespaced per build, which means if 2 consecutive builds try to write the same file there without cleaning it up nicely the second will fail because builds run as different unprivileged users. It's better to make the build use `NIX_BUILD_TOP` instead since that's managed by nix and will be cleaned up automatically regardless if the build fails or not.
(this can be a problem regardless if sandboxing enabled or not)
- Similarly localhost is not namespaced either, if multiple builds try to listen on the same port at the same time one of them will fail. Because of this the nix sandbox needs explicit whitelisting of builds that are allowed to do this with `__darwinAllowLocalNetworking = true;`.
