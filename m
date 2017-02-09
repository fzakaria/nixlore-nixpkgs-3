From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase file system (KBFS) not working?
Date: Thu, 09 Feb 2017 01:34:42 +0000
Message-ID: <22375.c278519851@nixpkgs.nixlore.dev>
In-Reply-To: <22375@nixpkgs.nixlore.dev>
References: <22375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22375#issuecomment-278519851
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work just fine for me. Specifically, after already having installed `keybase`, this is what I did:
~~~bash
$ nix-env -f '<nixpkgs>' -iA kbfs
$ sudo mkdir /keybase
$ sudo chown $USER /keybase
$ KEYBASE_RUN_MODE=prod kbfsfuse /keybase
$ cat /keybase/public/suprdewd/hello.txt
~~~

Note that I do get a warning every second, though:
~~~
▶ WARNING Background keep alive hit an error: method 'sessionPing' not found in protocol 'keybase.1.session'
~~~
But apparently it doesn't seem to matter.

The latest version of `keybase`, which is the one that we have packaged, is from [Oct 26, 2016](https://github.com/keybase/client/releases/tag/v1.0.18). The packaged version of `kbfs` is slightly newer, or from [Nov 18, 2016](https://github.com/keybase/kbfs/commit/aac615d7c50e7512a51a133c14cb699d9941ba8c). I don't know why this version of `kbfs` was used (@aristidb?), but it's probably just because it was the latest version when it was packaged (the same day).

But I tried building a version of `kbfs` that was closer to the version we have of `keybase`, [8cd5e0bb07](https://github.com/keybase/kbfs/commit/8cd5e0bb07e731a649afe1c9c712cf0bb93211bb) to be precise. That version seemed to work just as well, but without the annoying warnings.

Not suggesting anything, but just an FYI.
