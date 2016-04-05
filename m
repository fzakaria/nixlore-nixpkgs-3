From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running tinc via systemd does not seem to able to use dns
Date: Tue, 05 Apr 2016 13:51:34 +0000
Message-ID: <14433.c205814370@nixpkgs.nixlore.dev>
In-Reply-To: <14433@nixpkgs.nixlore.dev>
References: <14433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14433#issuecomment-205814370
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I figured out what caused this issue, in upgrade chroot=true; is now the default.  Setting my chroot=false; resolves the issue.  Does anyone have a method for pulling in the resolv.conf in the chroot?  Or do people get around this issue by just not using dns?
