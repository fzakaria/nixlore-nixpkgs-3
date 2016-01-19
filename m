From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System fails to build after latest unstable update
Date: Tue, 19 Jan 2016 07:42:14 +0000
Message-ID: <12461.c172765491@nixpkgs.nixlore.dev>
In-Reply-To: <12461@nixpkgs.nixlore.dev>
References: <12461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12461#issuecomment-172765491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh: line 1: source: /nix/store/9ndszsw5gziw31xx9d9bc3bfxk1x5bmm-stdenv/setup: cannot execute binary file

Well, the first file `source`s the other one. It works perfectly fine for me. The file is not executable but bash should not try to "execute" it and docs for `source` explicitly say the file need not be executable. I don't have a clue what's going on.
