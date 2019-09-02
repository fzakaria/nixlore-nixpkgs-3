From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Mon, 02 Sep 2019 15:07:52 +0000
Message-ID: <67835.c527179399@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527179399
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Runtime bazel now also depends on the distdir setting which appears
> in the global configuration file. This increases the bazel closure
> size by 85 MO for stuffs which can normally be downloaded at runtime
> by bazel. However, any invocation of buildBazelPackage (such as in
> bazel-watcher) may fail in nix sandbox if theses files are not
> available at runtime.

Are you sure this isn’t an upstream regression? It looks highly dubious to me.
