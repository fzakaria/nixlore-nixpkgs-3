From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 3.1 is broken on darwin
Date: Wed, 31 Aug 2016 11:30:29 +0000
Message-ID: <18137.c243736528@nixpkgs.nixlore.dev>
In-Reply-To: <18137@nixpkgs.nixlore.dev>
References: <18137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18137#issuecomment-243736528
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10.9, but yeah, I'd expect that would cause an error like this: https://developer.apple.com/reference/coreaudio/kaudioformatenhancedac3

I guess the weird thing is that I wouldn't expect ffmpeg to just break on Mac OS < 10.11. Perhaps something else we're doing makes it believe we're on 10.11 (it might reach out to impure paths to determine that) and then when it tries to use the SDK it fails?
