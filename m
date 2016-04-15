From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go packages capture paths under /tmp
Date: Fri, 15 Apr 2016 14:54:26 +0000
Message-ID: <13995.c210491717@nixpkgs.nixlore.dev>
In-Reply-To: <13995@nixpkgs.nixlore.dev>
References: <13995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13995#issuecomment-210491717
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of a cheap way and an expensive way to solve this.

The cheap way:
Make the numeric suffix to `drv` fixed length - eg 8 digits. Then at least the strings are always going to be the same length so they can probably be safely patched out by just replacing them with spaces or something. I would still worry about the effect of that though.

The expensive way:
Make all builds occur within a chroot (or similar) and just bind-mount in the build-inputs. With this approach, it doesn't matter if paths are captured as they're always going to be the same. Essentially the state of the build machine fs is masked out. There would then be no need to edit the binary, and no need for the check you suggest above.
