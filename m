From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/fetchgitlab: enable to pass private_token as an option
Date: Thu, 19 Mar 2020 17:08:32 +0000
Message-ID: <82804.c601303302@nixpkgs.nixlore.dev>
In-Reply-To: <82804@nixpkgs.nixlore.dev>
References: <82804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82804#issuecomment-601303302
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing environment variables is unlikely to work because of the sandbox.
Even if you disable the sandbox, the build is executed by the daemon, not by the nix-build process for which you set the environment variable.
Also if you do so, *anyone* with enough privileges to run builds can leak the environment variable.
No security is gained overall.
