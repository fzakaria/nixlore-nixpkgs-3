From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mismatch between /etc/systemd/user and /run/current-system/sw/lib/systemd/user
Date: Wed, 19 Oct 2016 14:40:33 +0000
Message-ID: <19110.c254833405@nixpkgs.nixlore.dev>
In-Reply-To: <19110@nixpkgs.nixlore.dev>
References: <19110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19110#issuecomment-254833405
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope that's the wrong fix. Our systemd uses the files from `/etc/systemd/user` and a file ends up there if you add the package to `systemd.packages`. This works as intended.
This issue is about `/run/current-system/sw/lib/systemd/...` being there when it should not since it's misleading.
