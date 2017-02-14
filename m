From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Tue, 14 Feb 2017 11:36:43 +0000
Message-ID: <18995.c279684220@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-279684220
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin It's probably not a big deal if it overwrites `-O1`, but it should not overwrite `-O0`. Maybe the best thing to do in that case is to exit with an error message informing the user that there is a conflict between optimization and hardening flags.
