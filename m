From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Fri, 08 Jan 2016 18:14:36 +0000
Message-ID: <11865.c170078434@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170078434
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar that looks like my `ec2-config` test failing, but I see no indication of my test being in there. Can you disable `ec2-config` for now and see if that fixes it?

Edit: or at least, it's exactly the same failure, caused by calling `nixos-rebuild` inside a VM test inside a sandbox, so it has no internet connection and can't retrieve the files it needs.
