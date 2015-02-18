From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-pkg: you don't have permissions to modify this file.
Date: Wed, 18 Feb 2015 19:42:45 +0000
Message-ID: <6419.c74933298@nixpkgs.nixlore.dev>
In-Reply-To: <6419@nixpkgs.nixlore.dev>
References: <6419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6419#issuecomment-74933298
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in the `ghcWithLibraries` function I've been meaning to fix but haven't gotten around to yet. The problem is that you have only _one_ library in that packet list (`cabal-install` is a tool but no library), and the wrapper function doesn't deal gracefully with that case. It sounds silly, I know, but you can remedy that issue by (a) adding a second library to the environment, say `ghc-paths`, or by (b) removing `cabal-install`.
