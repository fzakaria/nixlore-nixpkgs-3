From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Thu, 01 Nov 2018 15:17:01 +0000
Message-ID: <49228.c435074176@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-435074176
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @bjornfor's comment as well as my answer vanished on the `push --force` required for handling the merge conflict that arose from another package adding its id to `ids.nix`.

I reproduce them here for convenience: ([source](https://github.com/NixOS/nixpkgs/commit/29d7b28ac7d66f67abaa6d2d497c7c431b97a2b2#diff-d6445ebce1854ca67a03fc47fdb43c90R6))

(on the `if which sendmail > /dev/null 2>&1; then` line of `system-sendmail`)
@bjornfor 
> If you change which to command -v you remove one implicit dependency. (command -v is part of posix sh, whereas which is an external binary thay may or may not exist on the system.)

@Ekleog 
> Good point! Actually this mistake of mine hid a bug in the previous system-sendmail: when it's in $PATH then it infinite-looped.
>
> Both issues are fixed in latest push -f (required due to a merge conflict)
