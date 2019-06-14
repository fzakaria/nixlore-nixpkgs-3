From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Fri, 14 Jun 2019 21:20:39 +0000
Message-ID: <63103.c502266991@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-502266991
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break the [programs.ssh.matchBlocks](https://rycee.gitlab.io/home-manager/options.html#opt-programs.ssh.matchBlocks) option in Home Manager. That option allows use of list when the order matters and an attribute set as a convenience for users whose setup does not require a certain order.

I believe I originally had it as a `listOf` but got complaints that it was cumbersome for simple setups.

I don't particularly mind switching back to `listOf` since I, in principle, agree about the rationale for deprecating `loaOf` but thought I'd make a note of this use-case.
