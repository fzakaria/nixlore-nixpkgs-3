From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 13:07:25 +0000
Message-ID: <80950.c1831864383@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1831864383
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't understand yet is why _bazelisk_ respects a _.bazeliskrc_ file, but it does not read the _.bazelversion_ file. Perhaps it's sensitive to the name with which it was invoked, and decides that way which of these two control files it should read.

Answering my own question, per [the _bazelisk_ documentation](https://github.com/bazelbuild/bazelisk/blob/82dba8f3ae272d24a6597442d665923b0735b509/README.md?plain=1#L44-L52), if a _.bazeliskrc_ file is present, _bazelisk_ will read that before it will read a sibling _.bazelversion_ file.

Note that [that same documentation suggests using _bazelisk_ as the _bazel_ program](https://github.com/bazelbuild/bazelisk/blob/82dba8f3ae272d24a6597442d665923b0735b509/README.md?plain=1#L28-L29), as Homebrew arranges automatically.
