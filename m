From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.3 -> 0.0.4
Date: Mon, 29 Apr 2019 02:46:12 +0000
Message-ID: <60404.c487439326@nixpkgs.nixlore.dev>
In-Reply-To: <60404@nixpkgs.nixlore.dev>
References: <60404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60404#issuecomment-487439326
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this tool work on NixOS?

I get:
```
[nix-shell:~/.cache/nix-review/pr-60404]$ ./results/bazelisk/bin/bazelisk  -h
2019/04/29 04:43:42 Downloading https://releases.bazel.build/0.24.1/release/bazel-0.24.1-linux-x86_64...
2019/04/29 04:43:57 could not run Bazel: could not start Bazel: fork/exec /home/zoid/.cache/bazelisk/bin/bazel-0.24.1-linux-x86_64: no such file or directory
```

Seems to download the Bazel executable for a generic distro. This doesn't work on NixOS because we don't have the dynamic linker at the same path.

Otherwise the update is fine.
