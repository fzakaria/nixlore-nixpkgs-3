From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver update to 0.26
Date: Thu, 26 Dec 2019 20:45:21 +0000
Message-ID: <76464.c569130858@nixpkgs.nixlore.dev>
In-Reply-To: <76464@nixpkgs.nixlore.dev>
References: <76464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76464#issuecomment-569130858
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about just generating one lock file and adding it as a patch ? Random example:
https://github.com/NixOS/nixpkgs/blob/1ea4896ae9cb4cafdfc023bd57084200d685d829/pkgs/applications/science/misc/rink/default.nix#L13

Pro: every other solution seems so painful
Con: cargo must manually be run on the source by the maintainer on each update to get a new cargo.lock file.
