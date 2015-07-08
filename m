From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 18:05:57 +0000
Message-ID: <8710.c119680345@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119680345
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer not to revert as it should be in working order if you did not get caught installing between d4fc2b4d99122ba6592835aa84f659b22aeea433 and cb343e7be6445a643a22992871a76e4911af2c49

The problem in this case seems to be that c38a9b607fada946bedefcd45f1ec836583a0e1d forced a rebuild prior to cb343e7be6445a643a22992871a76e4911af2c49 which caused broken installations. I've done some testing on my own fat32 systems which shows everything is now in working order. I'm trying to get confirmation from ts486 and roconner.

I'm also working on a test case for fat32 /boot's to make sure we don't see the regression in the future.
