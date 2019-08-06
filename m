From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 20:50:03 +0000
Message-ID: <66187.c518838623@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518838623
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand your question. `xlock` isn't failing, it just wasn't installed. And I consider that a bug, because it means that what `xautolock` is used for (locking the screen) _does not work out of the box._

In the default module configuration `${pkgs.xlockmore}/bin/xlock` is the default value for `locker`. This **does not** "install" xlock on the system as one might expect on other distributions.

In the service file for xautolock the part in braces is replaced by the output path of xlockmore in the nix store (something like `/nix/store/<hash>-xlockmore-<version>`). This means xautolock directly calls the binary xlock by using its canonical path `/nix/store/<hash>-xlockmore-<version>/bin/xlock`.

When you enter `xlock` in your shell and xlock is not found in any of the directories specified in your PATH environment variable and also not defined as a function, you get the error you posted in the first comment. This is perfectly normal when you did not specifically add it to your environment and does not interfere with xautolocks functionality.

Can you please confirm that the xautolock service is running and if so, post any errors you get from its log, using:
```
systemctl --user status xautolock.service
```
and
```
journalctl --user -eu xautolock.service
```
I can also confirm what @ma27 reported and am unable to reproduce any failure of `xautolock` or `xlock` itself on `release-19.03` and `master`.
