From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 03:54:07 +0000
Message-ID: <14883.c213234194@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213234194
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @grahamc I settled for `rmmod -f` back when I wrote the nixos module as there were issues when the camera was in use (OS crashes when cheese/skype/etc is running).

I'm OK in switching to modprobe as long as we manage to force unload the module (or stop the suspend).

I also noticed that the resume scripts are also failing and it'd be great if we could fix this too.

```
Apr 22 11:52:18 silverspark post-resume-start[1804]: FATAL: Could not read '/run/current-system/kernel-modules/lib/modules/4.3.6/extra/facetimehd.ko.xz': Invalid module format
Apr 22 11:52:18 silverspark systemd[1]: post-resume.service: Main process exited, code=exited, status=1/FAILURE
Apr 22 11:52:18 silverspark systemd[1]: Failed to start Post-Resume Actions.
```
