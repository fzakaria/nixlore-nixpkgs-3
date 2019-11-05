From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 21:31:41 +0000
Message-ID: <72401.c550030097@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-550030097
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess `findiso=` is similar to the `root=` kernel parameter, is it not? What is differnet about `findiso=` compared to it?

Oh, judging from the code, it takes only the _name_ of the file, and then it searches for it on all devices that it can find and mount. I imagine, there are better ways to do this through integration with udev or something like this, to only search removable drives or I dunno.
