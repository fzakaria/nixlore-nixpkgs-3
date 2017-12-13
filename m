From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Wed, 13 Dec 2017 02:08:04 +0000
Message-ID: <21748.c351258735@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-351258735
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like solution @ToxicFrog suggested is already in master. I can successfully mount sshfs using example in topic post.

However the mount point is accessible only for `root` user, but this is separate issue.
EDIT: the problem solved with `allow_other` in mount options
