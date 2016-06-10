From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 20:46:32 +0000
Message-ID: <16103.c225291316@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225291316
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vcunat if you look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix do you see anything that can breaks default output for Go builds?

Well, there is "out" and "bin" in that definition. IIRC `nix-env` will install "bin" by default. `nix-build` is a little annoying in this, as it will only create `result -> $out` symlink normally; I personally often use `nix-build -A foo.all` which creates symlinks for all outputs, e.g. adds `result-bin` in this case...
