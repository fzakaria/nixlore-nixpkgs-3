From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 10:14:49 +0000
Message-ID: <13119.c186150490@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186150490
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't break LUKs, I run LUKs as well and the interactive prompt.

Could go into /dev/kmsg, the reason not to, is because these aren't really
kernel messages?

But maybe instead of an option give a file path option instead? As a string
specifically, and empty string means disabling it? What do you think?

Although I'm not sure how to test for that during interpolation, is it
still `-n`?

Beware though, not all file paths is going to be valid, they may require
directory creation.
On 19/02/2016 8:56 PM, "Eelco Dolstra" notifications@github.com wrote:

> Is there a particular reason to make this an option? Options are bad.
> 
> Could this break interactive commands (like asking for a LUKS passphrase)?
> I guess if they do isatty on stdin they should be fine.
> 
> Maybe you could pipe to /dev/kmsg instead of a file? Then the output
> _will_ appear in the journal, along with timestamps.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186144687.
