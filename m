From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Tue, 03 Sep 2019 16:46:57 +0000
Message-ID: <66600.c527542380@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#issuecomment-527542380
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding your comment about the `-lgcc_s` flag, I do not know.

I had a look around:
  * The `squashfs` patch does not seem to touch anything related to `pthread_cancel`;
  * The used `Makefile` (from squashfs, used in [`sasquatch`'s build script](https://github.com/devttys0/sasquatch/blob/master/build.sh#L37)), does not have any kind of mention of the `gcc_s` lib.

So, I would not be inclined adding it.
