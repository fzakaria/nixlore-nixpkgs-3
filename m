From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remote unlocking encrypted root partition
Date: Fri, 26 Sep 2014 08:22:22 +0000
Message-ID: <4196.c56932979@nixpkgs.nixlore.dev>
In-Reply-To: <4196@nixpkgs.nixlore.dev>
References: <4196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4196#issuecomment-56932979
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doh, **root**. Sorry about confusing everyone.

Luckily, @lethalman is already working on getting systemd into initrd, which allows running sshd, luks mounting etc. His work is at https://github.com/lethalman/nixpkgs/commits/systemd and the discussion is at http://lists.science.uu.nl/pipermail/nix-dev/2014-August/013973.html

Current state is http://lists.science.uu.nl/pipermail/nix-dev/2014-September/014210.html

```
"systemd initrd is currently missing the resume, and lvm / luks stuff and
file system checks. So that may also take some relevant time. However it's
a good news it already takes a little less than usual to boot into stage 2.

Another regression is that stage 2 and systemd itself only show messages to
kmsg. It's like the console can't be used:
machine# [    1.592771] systemd[1]: Failed to acquire terminal: No such
file or directory

Not sure what I'm missing.

I will keep working on this, and porting bit by bit all the existing
things. Big todos are lvm, luks, resume and the installer."
```
