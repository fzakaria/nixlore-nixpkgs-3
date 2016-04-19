From: "choochootrain" <choochootrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbanish: init at 1.4
Date: Tue, 19 Apr 2016 08:41:20 +0000
Message-ID: <14815.c211800743@nixpkgs.nixlore.dev>
In-Reply-To: <14815@nixpkgs.nixlore.dev>
References: <14815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14815#issuecomment-211800743
X-GitHub-Login: choochootrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this builds but i now i'm seeing this when i try to add it to my env for manual testing:

```
$ nix-env -f . -iA xbanish
installing ‘xbanish-1.4’
building path(s) ‘/nix/store/xbhbc00h05pwb8b7a0805iyr78z0hwsh-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
error creating link ‘/nix/store/xbhbc00h05pwb8b7a0805iyr78z0hwsh-user-environment/bin’: File exists at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 87.
builder for ‘/nix/store/dmfpwy5sw5ad4f3vkprdkjglsam4c1dk-user-environment.drv’ failed with exit code 17
error: build of ‘/nix/store/dmfpwy5sw5ad4f3vkprdkjglsam4c1dk-user-environment.drv’ failed
```

i think i broke something while juggling the commit between 16.03 and master improperly. have you seen this before?
