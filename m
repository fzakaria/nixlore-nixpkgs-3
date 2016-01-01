From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager tries to execute /sbin/modprobe
Date: Fri, 01 Jan 2016 23:00:54 +0000
Message-ID: <12063.c168346196@nixpkgs.nixlore.dev>
In-Reply-To: <12063@nixpkgs.nixlore.dev>
References: <12063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12063#issuecomment-168346196
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the path `/sbin/modprobe` seems to be hard coded in the networkmanager source. The solution is probably to patch this with `/run/booted-system/sw/bin/modprobe`.
