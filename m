From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 09:56:01 +0000
Message-ID: <13119.c186144687@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186144687
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular reason to make this an option? Options are bad.

Could this break interactive commands (like asking for a LUKS passphrase)? I guess if they do `isatty` on stdin they should be fine.

Maybe you could pipe to `/dev/kmsg` instead of a file? Then the output _will_ appear in the journal, along with timestamps.
