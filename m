From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 15:59:14 +0000
Message-ID: <13119.c186276263@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186276263
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using /dev/kmsg is far preferrable. Note that systemd also logs early boot messages to kmsg, so there is precedent. 

Maybe /run/log can be used as a fallback if /dev/kmsg doesn't exist / isn't writable, but I don't think this needs to be configurable.
