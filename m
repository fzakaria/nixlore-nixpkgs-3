From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Pass `cryptsetup` to allow usage of `systemd-cryptsetup-generator` for `/etc/crypttab`
Date: Tue, 22 Mar 2016 22:04:01 +0000
Message-ID: <14074.c200051526@nixpkgs.nixlore.dev>
In-Reply-To: <14074@nixpkgs.nixlore.dev>
References: <14074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14074#issuecomment-200051526
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why make this conditional at all? Other distros enable it, why shouldn't NixOS? Apart from potentially breaking peoples systems of course.

If there are environments where it really is unwanted it could be disabled similar to `enableKDbus` in the current expression. See https://github.com/systemd/systemd/blob/master/configure.ac#L838. But the majority of users shouldn't have to jump through hoops to gain this functionality.

Edit: Oops, just noticed the circular dependency. `systemd` depends on `cryptsetup` which depends on `lvm2` which depends on `systemd`. Would adding a `lvm2_without_udev` as `buildInput` to `cryptsetup` be acceptable? Though decoupling `udev` from the `lvm2` expression can get ugly.
