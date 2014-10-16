From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SourceGraph doesn't work
Date: Thu, 16 Oct 2014 09:20:16 +0000
Message-ID: <4297.c59335205@nixpkgs.nixlore.dev>
In-Reply-To: <4297@nixpkgs.nixlore.dev>
References: <4297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4297#issuecomment-59335205
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could argue that `SourceGraph` is useless without `graphviz` and that the packages should require the `dot` program as a BuildTool in its Cabal file to discover the complete path to that tool during the configure phase of the build, and hard-code the path into the binary so that it can run `dot` without depending on additional environment variables such as $PATH. From that point of view, the issue should be fixed upstream. As it is now, `SourceGraph` requires the Haskell package `graphviz`, but not the C package `graphviz`.

If upstream is unwilling to see it that way, then we could remedy the issue in NixOS, i.e. by patching the source code during the build (replace "dot" with "${graphviz}/bin/dot"). We could also add the graphviz utilities to the `propagatedUserEnvPkgs` attribute to make sure Nix installs them along with `SourceGraph` (although I think patching hard-coding the full path in the binary would be cleaner).
