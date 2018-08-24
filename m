From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Fri, 24 Aug 2018 12:29:19 +0000
Message-ID: <45512.c415744410@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415744410
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't diff output also hardcode numbers? I suppose if it's more lenient we could generate a patch and apply it, but it would still depend either on the exact number, or the exact text surrounding the place where we want to add text.

`scripts/bootstrap/compile.sh` takes `"${@}"` as last argument, so it has built-in support for passing additional arguments, no line-based ad-hoc patching needed that will throw strange errors should the file change with an update.
