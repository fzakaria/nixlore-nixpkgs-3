From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 20:55:12 +0000
Message-ID: <87661.c735452505@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735452505
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli As I've argued in https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-695816953, I don't think the current sandboxing levels of the PR should be used. I want levels
- `0` for no sandboxing, the default
- `1` for sandboxing of the first iteration of the module, this will have to be backwards compatible, we can't change any options this level sets
- `full` for the "latest" set of sandboxing options, currently just an alias to `1`. Maybe this should be called `latest` instead. This is the variant, and the only one, that may break your service as new levels are introduced.

So there is a clear contract here:
- Set it to a number for backwards compatibility but not necessarily the latest set of defaults
- Or set it to `full`/`latest` for the latest set of defaults, but not necessarily backwards compatibility

And actually, we can even drop the `full`/`latest` level from this PR imo, and it would still be an improvement to the status quo. I want to be able to easily sandbox a module, and that is what this would achieve.
