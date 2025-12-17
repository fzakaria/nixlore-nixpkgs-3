From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Wed, 17 Dec 2025 15:18:42 +0000
Message-ID: <32556.c3665827751@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-3665827751
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to capture and transcribe the logs I see on shutdown:

```bash
[  257.826441] (sd-umoun[5052]: Failed to unmount /run/shutdown/mounts/38f870ec48758433: Device or resource busy
[  257.828854] watchdog: watchdog0: watchdog did not stop!
[  257.828909] shutdown[1]: Unable to finalize remaining filesystems, ignoring.
```

I've tried all options above but I can never get rid of this log message. I can't even find these lines in `journalctl` for some reason, had to record and transcribe it by hand.

Anyone have any clue how to hide, get rid of or fix these messages?
