From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 28 May 2019 18:46:48 +0000
Message-ID: <62137.c496641317@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-496641317
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm completely baffled... this package is working fine for pdfs with video on Ubuntu with `wrapProgram`, but not NixOS. For it to work on NixOS, I can do the following:

```bash
> pympress has_video.pdf
[ video fails ]
> nix-shell -p pympress
$ pympress has_video.pdf
[ video succeeds ]
```

Any idea why this only works in a shell?
