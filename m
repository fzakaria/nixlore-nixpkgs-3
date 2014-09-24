From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: do not strip regular files from install dir
Date: Wed, 24 Sep 2014 12:13:53 +0000
Message-ID: <4255.c56660672@nixpkgs.nixlore.dev>
In-Reply-To: <4255@nixpkgs.nixlore.dev>
References: <4255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4255#issuecomment-56660672
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix packages should not pollute the top-level directory. That's why these files were removed. A better solution is to do what the openjdk Nix expression does, namely, put everything in $out/lib/openjdk (with some symlinks like $out/bin).
