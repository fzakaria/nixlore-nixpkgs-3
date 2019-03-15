From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Fri, 15 Mar 2019 12:00:42 +0000
Message-ID: <57622.c473259542@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473259542
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this, I went down the same path and had a hard time to get rid of `subdirs.el` just to verify if that was the cause, but as you have verified, it was more complicated than that.

You bring up a lot of good points, now that I think about it I installed the packages through `package.el` at that time, so that is a totally different process, so it might be that those dists are doing the same after all.

I have not have `realgud` working with nix. After your research I find I understand the process a little bit better. So it is possible to add `.nosearch` to directories to have them ignored by the `subdirs.el` script?

I just find it a bit strange that all directories are included like this, is this the fault of all these packages, that they don't have `.nosearch` in those directories that shouldn't be included?

I will try to add `.nosearch` to realgud and try to build it. If it works, I will make a PR to the official repo and if it is not wanted I will patch the nixpkgs version.

Thank you.
