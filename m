From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: enable systemd cgroup accounting by default
Date: Tue, 20 Aug 2019 09:30:27 +0000
Message-ID: <66984.c522934204@nixpkgs.nixlore.dev>
In-Reply-To: <66984@nixpkgs.nixlore.dev>
References: <66984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66984#issuecomment-522934204
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas said in 2018:

>I think having it false by default is ok, we can have a different discussion about it if we want to enable this or not and when.

Source: https://github.com/NixOS/nixpkgs/pull/36772#issuecomment-376421699

So here we are.

For me, it's OK to have it just enabled when needed (e.g. for netdata). I havn't used it outside that.

But since Ubuntu, Fedora and Arch Linux have it enabled by default, we could enable it too by default for everyone. Or just desktop users.

Source: https://docs.netdata.cloud/collectors/cgroups.plugin/#monitoring-systemd-services

And since systemd now enables some options by default, we should have at least enabled them. And why not all to provide the full feature to our users.

Source: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-522609939

Like said earlier, i had no performance issues, but i didn't measure the difference.
