From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Wed, 09 May 2018 12:03:03 +0000
Message-ID: <24256.c387716404@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-387716404
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'll add a comment how I fixed this in my case. I ran the failing command with `LD_DEBUG=libs some_failing_command` and then read from the last few lines what library it failed to find. Then added that to the environment and repeat until the command succeeds. For instance, in my case, adding `xlibs.libX11` and `xlibs.libXi` to the environment solved the issue.

Background: I have FHS user env for Conda and when I launched IPython (`ipython --pylabs`) installed by Conda, I got the error: `This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".` So I just needed to add all relevant libraries to this FHS user env. This is probably very different scenario than the OP (or others) had, but just thought I'd share this here in case someone has a similar issue as I did and looks for help here.
