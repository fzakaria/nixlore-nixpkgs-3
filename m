From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badPath: resolve path before check
Date: Thu, 21 Jul 2016 09:37:46 +0000
Message-ID: <17132.c234205305@nixpkgs.nixlore.dev>
In-Reply-To: <17132@nixpkgs.nixlore.dev>
References: <17132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17132#issuecomment-234205305
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-writing paths with `realpath` is almost certainly a bad idea. I've had a setup once, where the `/nix` hierarchy resided on an NFS drive that was auto-mounted by hundreds of machine when they accessed that path. The real path at runtime was something like `/dev/vol0/xyz/whatever` and `/nix` simply pointed there, but that path varied from one machine to the next. So packages that tried to use "canonic" paths ended up broken because their attempts to access their files wouldn't trigger the automounter and fail.
