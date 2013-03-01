From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix xorg-server on vmware - was: Fix to make xlibs.xf86videovmware build
Date: Fri, 01 Mar 2013 01:27:33 +0000
Message-ID: <338.c14268543@nixpkgs.nixlore.dev>
In-Reply-To: <338@nixpkgs.nixlore.dev>
References: <338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338#issuecomment-14268543
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbenoist I glanced at some guides and I think most of kernel modules are there to get 3d acceleration working, but no it was not working for me after this patch alone, it is just a step in that direction.

This patch was my attempt to fix xorg-server on vmware, but I did not know how to test it with `services.xserver.videoDrivers` in `<nixos-config>`.  I ended up mounting the store and mutating it temporarily to test it out. I was successful it fixed the problem.  There is probably a better way, which I am eager to learn, but I do not know it yet.
