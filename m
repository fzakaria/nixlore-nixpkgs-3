From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.5.1 -> 0.5.2
Date: Fri, 25 Oct 2019 09:57:01 +0000
Message-ID: <71723.c546288755@nixpkgs.nixlore.dev>
In-Reply-To: <71723@nixpkgs.nixlore.dev>
References: <71723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71723#issuecomment-546288755
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior of this pkg is somewhat unusual. The script that it fetches and installs in the nix store is just a download wrapper, not the tool itself. At first run, it will DL [this bin](https://github.com/lihaoyi/mill/releases/download/0.5.2/0.5.2-assembly) under `$HOME/.mill`
So if you install the nix pkg and then go offline, you don't have an actual working tool. Same thing if you rely on the binary cache because, let's say, a firewall forbid you access to github.

Wouldn't it be possible to install the correct assembly for the target platform directly in the nix store?
