From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Fri, 21 May 2021 12:30:32 +0000
Message-ID: <85073.c845917142@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-845917142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently investigating this.
It definitely *isn't* because systemd is already mounting pstore, because that line has not just been part of systemd for 8 years, it also doesn't have an effect on NixOS - which is why we have a separate stanza in one of those files for reimplementing that part of systemd in NixOS, from which /sys/fs/pstore is missing.
On my system, /sys/fs/pstore is not mounted without this PR, and I am now upgrading it to unstable to see if something goes wrong specifically during activation (attempting to start it twice maybe?). 
If that's not the case, something else must be mounting /sys/fs/pstore and we need to find out what it is, because it's only present for a subset of users. One way to do so would be to start running auditd early in the boot.
