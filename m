From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Fri, 05 May 2017 06:57:15 +0000
Message-ID: <25414.c299395867@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-299395867
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Exactly, that's exactly the PR I first submitted for PyLTI :-). But for build dependencies, there is generally no need to propagate the builder/tools. For example, you would not add gcc to the propagatedBuildInputs of boost because despite the fixpoint, there is really no need to compile all the dependencies of, say, the `john` package with a custom gcc only because it uses a custom version. In all-packages, gcc is not overriden using the fixpoint, it is customised per-package. I guess the same applies here for pytest.
