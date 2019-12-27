From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Fri, 27 Dec 2019 13:31:04 +0000
Message-ID: <76552.c569270050@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-569270050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clarifying this @bb2020. The question is, are you sure the preStart script won't fail because the `ExecStartPre` is being run by `transmission` which is not privileged? Also what does this line do:

https://github.com/bb2020/nixpkgs/blob/c0cac417e4ad094dbd9a7ca2776d97b409722b8c/nixos/modules/services/torrent/transmission.nix#L141

?

As for this privileges doubt, according to `systemd.service`'s man page (see [this table](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=)), we should use the `+` as a prefix to the `ExecStartPre` and this will ensure the `ExecStartPre` script will be able to actually `mkdir` this directories.
