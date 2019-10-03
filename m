From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: make build reproducible and fix compiler wrappers
Date: Thu, 03 Oct 2019 15:16:14 +0000
Message-ID: <58964.c537990742@nixpkgs.nixlore.dev>
In-Reply-To: <58964@nixpkgs.nixlore.dev>
References: <58964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58964#issuecomment-537990742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This semi-breaks `cntk` because it needs GCC7 on one hand and uses `mpic++` on another so replacing `stdenv` doesn't help. I'd expect `mpic++` to use whatever compiler is currently in PATH by default, what is the right way to fix that?
