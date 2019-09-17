From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbec: init at 0.7.5
Date: Tue, 17 Sep 2019 23:56:45 +0000
Message-ID: <68717.c532445790@nixpkgs.nixlore.dev>
In-Reply-To: <68717@nixpkgs.nixlore.dev>
References: <68717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68717#issuecomment-532445790
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this program try to call into any executables that are expected to be in PATH?

Not by default. There is experimental support for "helm" where it uses os/exec to shell out to "helm" which makes it non-hermetic, but for the core supported functionality, it is self-contained.

If "helm" becomes an issue in future, I imagine it could be integrated through libraries in the upstream project, or it can be solved in nixpkgs with patches or by adding dependencies.
