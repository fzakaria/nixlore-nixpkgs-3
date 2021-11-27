From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Sat, 27 Nov 2021 00:43:09 +0000
Message-ID: <24311.c980477051@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-980477051
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After refreshing on the nature of `SSH_ASKPASS` and `GIT_ASKPASS`, here are some maybe relevant thoughts:

- Git is misusing `SSH_ASKPASS`, which is the root of our problem.  As defined by the OpenSSH man pages, `SSH_ASKPASS` is intended to only be used when `ssh` or `ssh-add` are not run from a terminal, and it is not intended to always be used just because it is present in the environment, and when things are run from terminals then it is not used and the terminal is used for asking, unless you set `SSH_ASKPASS_REQUIRE` to `prefer` or `force`.  This is consistent with NixOS always setting a default for it, which I appreciate because otherwise you'd not be able to, and probably wouldn't even notice that you need to, enter passphrases for things without terminals (I think).  The Git man pages say it uses `SSH_ASKPASS` just because it is present, which is inconsistent with its intended use.  Seems to me that Git should not use `SSH_ASKPASS` at all, and `GIT_ASKPASS=$SSH_ASKPASS` could be done if you want that.  But it's probably too late to expect Git to change this.

- Not having to mess with `SSH_ASKPASS` would be better for making Git ask on the terminal, but the Git docs do not specify how `GIT_ASKPASS=""` is handled, so I'd not want to depend on that into the future.  But I agree that's a better temporary workaround than nuking `SSH_ASKPASS` (I was angry at it delaying what I was originally trying to do with my day, and I'm used to it being unset by default in Ubuntu).

- `x11-ssh-askpass` failing to show its GUI window for me with MATE Desktop is some other bug.
