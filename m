From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Wed, 11 Jul 2018 17:15:09 +0000
Message-ID: <42735.c404245485@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-404245485
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a pretty good grasp on the bootstrap now, and the build should be fixed by tomorrow. In the meantime, have some debugging notes:

```org-mode
   - Yet another try at fixing the bazel build
     - https://github.com/bazelbuild/bazel/pull/4860/commits/5d4a78883393ad411e1dfb9671581fab6b5519f1
       looked promising, but was not it.
     - The internal module `@bazel_tools` is not recognized in the last step of
       the bootstrap.
     - Bootstrap: first compile bazel once with javac
       (~scripts/bootstrap/compile.sh~), then set everything up, so it can be
       compiled again with itself; ~libblaze.jar~ is the output (~blaze~ is the
       name of bazel’s server part).
       In this it fails to setup the bazel_tools repository to the correct path,
       so bazel doesn’t know where to find these repositories when no fetching
       is allowed (which was not set by default!)
     - If ~$BAZEL~ is set it will use the given bazel, otherwise it will use
       ~libbblaze.jar~ in the function ~run_bazel_jar~ at the bottom of
       ~scripts/bootstrap/compile.js~.
     - bazel takes an ~install_base~ argument. This is where the bazel
       distribution should be located.
     - The ~tools.WORKSPACE~ file for ~bazel_tools~ contains the directive
       ~local_repository(name = "bazel_tools", path = __embedded_dir__ + "/embedded_tools")~
       with the magic symbol ~__embedded_dir__~. This symbol is replaced in
       ~WorkspaceFactory.java~ by the actual path of
       ~$install_base/_embedded_binaries"~, so the combined path where bazel
       searches for ~bazel_tools~ should be
       ~$install_base/_embedded_binaries/embedded_tools~
     - If all of that sounds a little ad-hoc, it is because it is. Also, it is
       wrapped in a few hundred lines of ad-hoc shell code.
```
