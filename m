From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Changing setup.sh so it can load impure things from the fs
Date: Mon, 24 Dec 2012 15:47:33 +0000
Message-ID: <228.c11662399@nixpkgs.nixlore.dev>
In-Reply-To: <228@nixpkgs.nixlore.dev>
References: <228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228#issuecomment-11662399
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the '--cores' impurity was introduced, not only stdenv -- even nix had been modified. And it required only a the pass of one number, in short.

In the case of distcc/ccache the complexity is higher. One wanting network access, the other wanting read-write access to a path. Distcc can't run in the current nix chroot (unconditional new net namespace), but ccache could be used if a path is set into the chroot.
