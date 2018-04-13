From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Fri, 13 Apr 2018 20:29:37 +0000
Message-ID: <34939.c381252585@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-381252585
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `/nix` is not in the layer it shows up as `drw-------   4 root root     4 Apr 12 22:36 nix`. Users in the container can't list/read the store causing errors like binaries failing to find `ld-linux-x86-64.so.2`.
