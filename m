From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sun, 11 Dec 2016 23:31:13 +0000
Message-ID: <21011.c266316904@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266316904
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, you should understand, that `noXlibs` wasn't a culprit. I was able to build your configuration (with small fixes) in NixOps. The actual problem was during build phase, probably not all sources unpacked from source archive. You have tmp on tmpfs enabled, and Nix builds are done in `/tmp`, so I think you some tmpfs bug caused broken Nix builds.
