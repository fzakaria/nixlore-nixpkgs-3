From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sat, 10 Dec 2016 17:20:28 +0000
Message-ID: <21011.c266223950@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266223950
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've found out that `noXlibs = true;` is the line which forces xen rebuild. Can you try rebuilding without it?

BTW, your config builds fine (at least, xen starts building fine) in my NixOps installation. So I guess there are still some impurities involved (like `tmpfs` limit reached or bug in `tmpfs` or some Nix option set, etc...)
