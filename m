From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA/Xorg segfaults with hardened profile
Date: Thu, 30 May 2019 13:08:46 +0000
Message-ID: <61489.c497323119@nixpkgs.nixlore.dev>
In-Reply-To: <61489@nixpkgs.nixlore.dev>
References: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489#issuecomment-497323119
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest we repurpose this issue for general brokenness with the Graphene hardened allocator picked by default in the hardened profile.

According to https://github.com/NixOS/nixpkgs/pull/62238#issuecomment-497320679 it seems like the Graphene hardened allocator can't even run sshd properly. Nix also segfaults / runs out of memory when using that allocator. I think it's probably an OK choice for select applications but definitely not for systemwide use at this point.
