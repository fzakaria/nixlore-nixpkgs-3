From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Tue, 12 Jun 2018 21:09:49 +0000
Message-ID: <41858.c396734912@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-396734912
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like also when a new user is created, it isn't getting chmodded correctly, leaving me unable to login through SDDM (Xauthority unable to be written?). Chmodding my home directory non-recursively to 700 does fix the issue.

Properly chmodded home (isaac) vs. what it's getting chmodded to when user is created (testing14).
![image](https://user-images.githubusercontent.com/6174343/41317344-e8a5409e-6e62-11e8-8e4a-2255761493cf.png)

I'm not sure if it's related to this PR or not but I didn't seem to start having issues until I applied the patch to a local copy of the nixos-18.03 channel.

Possibly related to this? https://github.com/bobvanderlinden/nixpkgs/blob/e406c2d95d497da3ca6d05ac0c0a84188d372bed/nixos/modules/config/update-users-groups.pl#L218
