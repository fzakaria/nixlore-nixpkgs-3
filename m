From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Thu, 05 Jun 2014 00:02:31 +0000
Message-ID: <2821.c45167340@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45167340
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai 

I'm pretty sure that `mutableUsers` works by entirely rebuilding/replacing `/etc/passwd`. For your No2, it would require extra work to keep the old users around, and with nothing to really gain. `mutableUsers` is probably a bit of a misnomer; when `true`, the activation script completely ignores any existing users, even if you've made changes in your `configuration.nix` - which, ironically, might sound quite a bit like immutability. Whereas `false` results in `/etc/passwd` being completely rewritten to match `configuration.nix`, which might sound a bit like mutability.

I would explain the purpose of `mutableUsers` thusly. Let's say you have a user Bob. Bob takes ownership of a file. When Bob does so, linux records the `uid` of Bob - not his name, of course. Some time down the road, bob decides he wants to be called Jack, so he changes his name. With MU set to `true`, what would happen is Bob would still exist while a new user Jack would come into existence, and of course that file Bob took ownership of would still belong to this old phantom Bob. This whole problem would have been avoided if Bob had explicitly specified his `uid` and MU was `false`, because then there would only be Jack in `/etc/passwd`, and with the same old `uid` from when Jack was known as Bob. It's a silly example, but I hope it make the purpose more clear.

IMO, idempotency might be a better descriptor than immutability - given a `nixos-rebuild switch` on machine A with config C, you end up with the exact same result running `nixos-rebuild switch` on any machine B with config C, regardless of orderings or previous executions.

If if you could have what you ask for, you logically run into the problem where you have a conflict between an existing user's `uid` and a user specified in your configuration: how do you resolve this conflict? I don't think there's a good, sensible answer to that question, which is why such behavior isn't good. What would you really gain, anyways?

(Edited: resolved an ambiguity.)
