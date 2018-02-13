From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Tue, 13 Feb 2018 16:09:35 +0000
Message-ID: <21748.c365314723@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-365314723
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been fixed with the release of sshfs 3.3.0 as is evident from https://github.com/libfuse/sshfs/commit/82dfbeb7c5b8d316d59df2d99f22a7dac5e81605. Looks like @ToxicFrog's suggestion is the way to go.

For the other FUSE modules in Nixpkgs this leaves us with either adding the necessary symlink as done with bindfs (#14302) or reporting the issue upstream as well.
