From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Mon, 10 Apr 2017 17:55:35 +0000
Message-ID: <19468.c293028055@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-293028055
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. I think I ended up here due to a related issue, which is my journal being spammed with:
```text
Apr 10 10:52:31 nixums kernel: grsec: From 50.168.44.39: denied RWX mmap of <anonymous mapping> by /nix/store/7gvylfn1mrxh2sc1r5vdh5sg4pyhfpx0-pcre-8.40-bin/bin/pcregrep[pcregrep:20602] uid/euid:0/0 gid/egid:0/0, parent /etc/admin/rejected-emails[rejected-emails:20600] uid/euid:0/0 gid/egid:0/0
```
I think this would be affecting anyone who pulled from the binary cache. In my case, I'm just running a script in cron and pcregrepis being denied an mmap each time.
