From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to patch a program which relies on /proc/[pid]/exe?
Date: Sun, 16 Apr 2017 18:53:49 +0000
Message-ID: <24955.c294367810@nixpkgs.nixlore.dev>
In-Reply-To: <24955@nixpkgs.nixlore.dev>
References: <24955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24955#issuecomment-294367810
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you aren't, I'm just new to Nix, learning the tricks. So, replacing [this line](https://github.com/joejulian/xterm/blob/defc6dd5684a12dc8e56cb6973ef973e7a32caa3/misc.c#L794) with `child_exe = "<whatever $out/bin/xterm evaluates to>";` before compilation is the way to go? What would be preferred, a `sed` or a `.patch`? I was also thinking that maybe the behavior of `/proc/[pid]/exe` could be adjusted (to point at the wrapping script), but it appears that's an infeasible task.
