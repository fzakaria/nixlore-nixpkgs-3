From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbec: init at 0.7.5
Date: Wed, 18 Sep 2019 00:20:11 +0000
Message-ID: <68717.c532464179@nixpkgs.nixlore.dev>
In-Reply-To: <68717@nixpkgs.nixlore.dev>
References: <68717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68717#issuecomment-532464179
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this program try to call into any executables that are expected to be in PATH?
> 
> Not by default. There is experimental support for "helm" where it uses os/exec to shell out to "helm" which makes it non-hermetic, but for the core supported functionality, it is self-contained.
> 
> If "helm" becomes an issue in future, I imagine it could be integrated through libraries in the upstream project, or it can be solved in nixpkgs with patches or by adding dependencies.

Excellent. Usually for things like with `helm` we could wrap the executable with a shell script that adds an entry to PATH, or hardcode it within the source.
