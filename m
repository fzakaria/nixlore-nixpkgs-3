From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: bytecode in /bin
Date: Fri, 29 Sep 2017 19:09:38 +0000
Message-ID: <29896.c333212886@nixpkgs.nixlore.dev>
In-Reply-To: <29896@nixpkgs.nixlore.dev>
References: <29896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29896#issuecomment-333212886
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking that you might be able to leave it in the originating package's nixstore directory, but leave it out of `/run/current-system/sw/bin` and it might still be able to find it, but looking at the structure of symlinks and wrappers, it looks like that might not be the case.

The main reason that this irritates me is that it shows up as the first entry in my command launcher. Since it's only a few python binaries (and not libraries) that are responsible for this, I would be in favor of just removing it. However, perhaps others won't agree that it's worth the performance hit.

What do you think?
