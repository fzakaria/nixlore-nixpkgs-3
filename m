From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pycurl2, a Python interface to libcurl
Date: Sun, 11 Aug 2013 09:18:12 +0000
Message-ID: <816.c22454876@nixpkgs.nixlore.dev>
In-Reply-To: <816@nixpkgs.nixlore.dev>
References: <816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/816#issuecomment-22454876
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it failed because Hydra is using `nix.useChroot = true`, and the chroot environment does not have an `/etc/resolv.conf`.  You may want to use `nix.useChroot` locally as well.
