From: "judaew" <judaew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase, keybase-gui, kbfs: 4.6.0 -> 4.7.2, added dependencies
Date: Sat, 19 Oct 2019 14:10:06 +0000
Message-ID: <71287.c544148575@nixpkgs.nixlore.dev>
In-Reply-To: <71287@nixpkgs.nixlore.dev>
References: <71287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71287#issuecomment-544148575
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Yes, executables are needed at runtime. I analyzed the code and I came to the conclusion that Keybase already has GnuPG support for Nix ([pinentry_nix.go](https://github.com/keybase/client/blob/master/go/pinentry/pinentry_nix.go)).

I was a little skeptical about `fuse`. But the experiment showed that PATH is found automatically. I previously removed `fuse` from Ubuntu and verified that `kbfs` is not working properly because of this. 

But I'm not sure about `osxfuse`, since it looks like the location is set within lines [options.go#L295-L313](https://github.com/keybase/client/blob/master/go/vendor/bazil.org/fuse/options.go#L295-L313). And within lines [285 to 290](https://github.com/keybase/client/blob/master/go/vendor/bazil.org/fuse/options.go#L279-L293) the path to the native `osxfuse`, if another is not available. I think it should work both ways.
