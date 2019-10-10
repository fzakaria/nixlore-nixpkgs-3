From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel does not read /etc/bazelrc
Date: Thu, 10 Oct 2019 15:21:20 +0000
Message-ID: <70911.c540638075@nixpkgs.nixlore.dev>
In-Reply-To: <70911@nixpkgs.nixlore.dev>
References: <70911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70911#issuecomment-540638075
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I do agree with your point of view. I'll try to propose a PR which restore the old behavior. In the meantime, I'm open to other comments on this issue.

Regarding the options you quote, they are used in a local `.bazelrc` during build only. The global bazelrc that I provide is way simpler:

```
build --override_repository=remote_java_tools_linux=/nix/store/syddjzd8w2vxh5ip2d01p5sf0gscr0gp-remote_java_tools_linux
build --distdir=/nix/store/xxz8rjkxs7ravd8zg8fm4qdrwdvxyxql-bazel-deps
```

Both were ad hoc solution for different problems, respectively issue #63096 and commit 67904dccbb0dfc01c9f8d242db6302cbdfcdb195.
