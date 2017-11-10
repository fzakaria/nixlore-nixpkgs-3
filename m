From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.0 -> 0.2.1
Date: Fri, 10 Nov 2017 16:05:33 +0000
Message-ID: <31460.c343513546@nixpkgs.nixlore.dev>
In-Reply-To: <31460@nixpkgs.nixlore.dev>
References: <31460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31460#issuecomment-343513546
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe lua(jit) should be in propagatedBuildInput (release notes say lua should always be available).

`propagatedBuildInputs` is only responsible for propogating a dependency in another build (e.g. if package A propogates B, then inclusion of A as a build input in package C implies that B will also automagically be one of C's build inputs). As the PR stands, `nvim` references the luajit store path directly within e.g. `rpath`s and any other paths referencing luajit resources.

This works as expected: `:lua print(1+1)`
