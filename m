From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Tue, 26 Feb 2019 13:41:09 +0000
Message-ID: <50939.c467441852@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-467441852
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated version works.

Minutes ago, I have just switched to unstable and try to use singularity, but it complains about UID error. 

Then I struggled for a while and find that maybe this is caused by I turned on program.singularity and simultaneously put singularity in pkgs. Then the /run/current-system/sw/bin/singularity points to the latter one.

Finally I removed singularity in pkgs, and keep only program.singulariy enabled, then it works.
