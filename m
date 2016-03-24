From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Pass `cryptsetup` to allow usage of `systemd-cryptsetup-generator` for `/etc/crypttab`
Date: Thu, 24 Mar 2016 11:31:02 +0000
Message-ID: <14074.c200797331@nixpkgs.nixlore.dev>
In-Reply-To: <14074@nixpkgs.nixlore.dev>
References: <14074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14074#issuecomment-200797331
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm totally for enabling it by default :) I'm just trying to find a nice way to do it. 

Right now I've got a second branch where `systemd-cryptsetup-generator` is a separate derivation - I just can't figure out how to merge it into systemd for use in `systemd.package`. Simple stuff like `buildEnv` doesn't work (fails with some kind of initrd-error). I suppose I have to introduce a separate option (or somehow extend/improve `systemd.generators`)
