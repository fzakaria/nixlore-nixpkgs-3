From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Mon, 19 Nov 2018 10:35:54 +0000
Message-ID: <50218.c439847259@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-439847259
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if there is a more simple way to prefetch dependencies for Bazel builds in `nixpkgs`?

`bazel sync --experimental_repository_resolved_file <filename>` is able to produce some kind of lock file, but it’s kinda verbose and not in a well-known format, but skylark. It might be possible to `eval` it with a python interpreter and spew out some json.
