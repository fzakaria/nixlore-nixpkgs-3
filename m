From: "mhhf" <mhhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Fri, 29 May 2020 12:22:41 +0000
Message-ID: <63705.c635943174@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-635943174
X-GitHub-Login: mhhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone is having the same issue, the problem was with `libstdc++.so.6` not being found by clinfo and other tools. Extending the `LD_LIBRARY_PATH` in a shell.nix (e.g. `LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib64:$LD_LIBRARY_PATH";`) solved that issue.
