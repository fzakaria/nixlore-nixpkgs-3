From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Fri, 29 Apr 2016 12:06:25 +0000
Message-ID: <15060.c215694421@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215694421
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to confess that I do not have working isns setup. So the packaging is tested only in the sense that "do all binaries execute ok on a first glanze". What's missing is wrapping the /etc configuration into a nixos module. The var part seems to end up in the right place.

I introduced the open-isns package because open-iscsi has a dependency on the library part of it. My alternative would have been to cut the daemons and utils out of the packaging and only ship headers and lib, but then I opted for providing a not fully-tested package instead of no package.
