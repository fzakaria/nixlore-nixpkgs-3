From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce some node packages technical debt
Date: Sun, 15 Mar 2020 16:40:25 +0000
Message-ID: <82662.c599234503@nixpkgs.nixlore.dev>
In-Reply-To: <82662@nixpkgs.nixlore.dev>
References: <82662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82662#issuecomment-599234503
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generate.sh would consistenly fail on unreliable network and I getting the original from git is more involving (as in you need to understand more) than just rerunning the script
The error comes from a review-induced change but the fix consists in changing
`cd "$NODE_NIXPKGS_PATH/pkgs/development/node-packages"` to `cd "$NODE_NIXPKGS_PATH"`
