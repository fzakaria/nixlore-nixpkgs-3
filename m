From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Sun, 14 Apr 2019 10:32:06 +0000
Message-ID: <54990.c482944077@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-482944077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has not been fixed:
```
$ nix run -f https://github.com/NixOS/nixpkgs/archive/0fc80a5.tar.gz mpv -c mpv "https://www.youtube.com/watch?v=MRqWaRMFsPs"
[15.9 MiB DL]
Driver 'opengl' has been replaced with 'gpu'!
Driver 'opengl' has been replaced with 'gpu'!
Playing: https://www.youtube.com/watch?v=MRqWaRMFsPs
 (+) Video --vid=1 (*) (av1 1280x720 25.000fps)
 (+) Audio --aid=1 --alang=eng (*) 'DASH audio' (opus 2ch 48000Hz) (external)
Failed to initialize a decoder for codec 'av1'.
Video: no video


Exiting... (Errors when loading file)
```
I'm regularly seeing this with many different YouTube vids.
