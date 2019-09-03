From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Tue, 03 Sep 2019 04:49:56 +0000
Message-ID: <67835.c527302739@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527302739
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Runtime bazel now also depends on the distdir setting which appears
> > in the global configuration file. This increases the bazel closure
> > size by 85 MO for stuffs which can normally be downloaded at runtime
> > by bazel. However, any invocation of buildBazelPackage (such as in
> > bazel-watcher) may fail in nix sandbox if theses files are not
> > available at runtime.
> 
> Are you sure this isn’t an upstream regression? It looks highly dubious to me.


> > Runtime bazel now also depends on the distdir setting which appears
> > in the global configuration file. This increases the bazel closure
> > size by 85 MO for stuffs which can normally be downloaded at runtime
> > by bazel. However, any invocation of buildBazelPackage (such as in
> > bazel-watcher) may fail in nix sandbox if theses files are not
> > available at runtime.
> 
> Are you sure this isn’t an upstream regression? It looks highly dubious to me.

Apparently bazel is trying to externalize all the rules. You can see here the reference for, amongst others, `rules_cc`: https://github.com/bazelbuild/bazel/blob/master/WORKSPACE#L456

Here you can see the discussion for `rules_python`: https://github.com/bazelbuild/bazel/issues/9006 which will be soon used by default, according to the release note: https://blog.bazel.build/2019/08/27/bazel-0.29.0.html

> Added --incompatible_load_python_rules_from_bzl, which will be flipped in a future Bazel version. To migrate, load Python rules from @rules_python.
