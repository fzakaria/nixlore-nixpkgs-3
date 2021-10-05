From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXC containers stop working after LXC upgrade due to hard-coded /nix/store paths
Date: Tue, 05 Oct 2021 20:43:06 +0000
Message-ID: <76853.c934802527@nixpkgs.nixlore.dev>
In-Reply-To: <76853@nixpkgs.nixlore.dev>
References: <76853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76853#issuecomment-934802527
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a solution:
1. set `environment.pathsToLink = [ "/share/lxc" ];`, potentially in the `virtualisation.lxc` module
2. change the lxc templater so it uses `/run/current-system/sw/share/lxc`
3. manually update existing containers

testing 1 and 3, will do 2 and PR it soon.
