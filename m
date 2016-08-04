From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 18:52:36 +0000
Message-ID: <17460.c237648237@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237648237
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://pastebin.com/azn0G2NU

chrome-sandbox tries to close fd#7, chrome appears to leak it to all of its children
and it doesnt search $PATH for it, so http://pastebin.com/x4JZ819r doesnt fix things

one solution would be to modify the nix package to
- move chrome-sandbox to a second output
- symlink the old chrome-sandbox location to /var/setuid-wrappers/chrome-sandbox
- install the setuid wrapper via nixos, even if chromium isnt installed (its only 23kb and is now its own output)
