From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash relocation GLIBC error
Date: Sun, 19 Nov 2017 14:26:42 +0000
Message-ID: <31541.c345520674@nixpkgs.nixlore.dev>
In-Reply-To: <31541@nixpkgs.nixlore.dev>
References: <31541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31541#issuecomment-345520674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library gets preloaded with all its dependencies (I think), replacing all of them in the process that you run.  Manually replacing libs in such ways is easy to get wrong.  Even our nixos solution for libGL and friends causes problems sometimes.
