From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Sat, 03 Sep 2016 14:19:19 +0000
Message-ID: <18222.c244549066@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244549066
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK @ttuegel, so instead of manually adding the .service and .socket files, this commit uses the units from dbus instead:

https://github.com/peterhoeg/nixpkgs/commit/44649916d37aa5b10c68683362a1e2a292cc9c38

We still need to actually activate them due to `Also` being ignored on NixOS, which is what we do in the NixOS module.

This basically supersedes the previously mentioned patch.

Now, @lethalman has a point about disabling dbus for certain users/outside X, which is currently not possible. But is there a reason why we cannot spawn a dbus service for all users? We spawn ssh-agent for everybody now.

Lastly, this causes quite a bit of recompilation, so I have only tested it in a VM and not on an actual machine used for daily work.

**Update**: "quite a bit of recompilation" is a serious understatement. It causes MASSIVE rebuilding.
