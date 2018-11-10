From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add writeOnly options to the module system
Date: Sat, 10 Nov 2018 21:54:33 +0000
Message-ID: <49766.c437624243@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766#issuecomment-437624243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature works for options that are obsolete, as in `config.nixpkgs.localSystem`, but also for options usage outside the declaring module is a mistake, like `nixpkgs.pkgs`.

`mkRenamedOptionModule` doesn't seem to help much for either of these because it must remain possible for the user to set a value for these. `nixpkgs.pkgs` was intended to be set by the user and in case of `nixpkgs.localSystem` the idea was to provide backward compatibility for defining, but to disallow reading because its meaning changes when cross-compiling.

I agree that we should be careful with adding rarely used attributes everywhere in the tree. That should be a good reason to look into a different implementation that avoids `internalValue`, but instead injects the `writeOnly` values only into the declaring module. Such an implementation does not require the extra attribute everywhere and enforces the encapsulation, which may be beneficial.

The approach of just breaking `config.nixpkgs.localSystem` and friends may actually be a better option. Providing the backward compatibility is harder than it seems and will cause the old approach to live on as a bunch of confusing legacy options.

In conclusion, the only valid use case now seems to be `config.nixpkgs.pkgs`, which is not sufficient for me to write a better implementation for this. I think it is a valid use case and I would like to see a `writeOnly` or similar flag one day, but that day may not be soon.
