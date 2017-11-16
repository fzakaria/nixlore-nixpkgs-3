From: "greyson" <greyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Thu, 16 Nov 2017 20:01:38 +0000
Message-ID: <31700.c345045599@nixpkgs.nixlore.dev>
In-Reply-To: <31700@nixpkgs.nixlore.dev>
References: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-345045599
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One-off impure workaround:
`export LD_PRELOAD=/usr/lib/libnss_compat.so.2`

note, this is probably unstable if nix glibc and arch glibc start to vary too much from eachother.
