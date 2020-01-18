From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Sat, 18 Jan 2020 23:55:31 +0000
Message-ID: <76851.c575949369@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-575949369
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the `tensorflowWithCuda` build in the master branch. `tensorflowWithCuda` is not built by default by hydra, because it has a non-free nvidia dependency.

We can’t block on tensorflow when merging bazel updates, because that’s a much too complex package (that is to say from what I hear it’s a shitfest to maintain). We couldn’t add it to downstream tests in the first place anyway, because of the nonfree blobs.



> I would also expect to keep both versions of the package. We are talking about the build system here, not some random leaf package where major version update is most probably fine.

Bazel just changed their versioning, they are going to release a new major version every three months for the foreseeable future as far as I can see.

nixpkgs is a snapshot, so if you need a workling tensorflow you can pin to an older version of nixpkgs until the tensorflow maintainers fix it to work with the current bazel. If you really need tensorflow to work on master, you can revert this patchset on top of e.g. a master checkout or a fork.
