From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: building java targets fails because bazel downloads ijar binary
Date: Tue, 18 Jun 2019 10:28:40 +0000
Message-ID: <63096.c503046106@nixpkgs.nixlore.dev>
In-Reply-To: <63096@nixpkgs.nixlore.dev>
References: <63096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63096#issuecomment-503046106
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is typical with bazel on nixos: every "prebuilt" binary fetched by any bazel rule will fail with the same issue.

We can fix each issue manually as they arise, but can we do better in a potential more generic way?

From what I know, the only place bazel may generate binaries from the outerworld are in repository rules, and especially the following rules:

- https://docs.bazel.build/versions/master/skylark/lib/repository_ctx.html#download
- https://docs.bazel.build/versions/master/skylark/lib/repository_ctx.html#download_and_extract
- https://docs.bazel.build/versions/master/skylark/lib/repository_ctx.html#extract

What are your thoughts about applying a recursive patchelf to patch at least the dynamic loader on the result of these rules?

Another option may be to just patch https://docs.bazel.build/versions/master/skylark/lib/repository_ctx.html#execute to rewrite the call to `/path/to/know/ld/loader binary_path` instead.
