From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 14:12:22 +0000
Message-ID: <12474.c172864769@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172864769
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm aware, and I've ended up adding it to my chroot nevertheless because I've run into cases where packages were broken.
However, this isn't very relevant. My real issue is: if we're shipping an impurity in NixOS, wouldn't we want it to be the most minimally-featured version of the program for the task at hand?
Does `/usr/bin/env` for shebang usage need the full feature set of GNU coreutils `env(1)`, and should we encourage relying on that? I'd consider the basic version I've added here the lesser of two evils.
