From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow passing extra paths to non-python packages into python.buildEnv.
Date: Wed, 22 Mar 2017 18:08:55 +0000
Message-ID: <18273.c288489175@nixpkgs.nixlore.dev>
In-Reply-To: <18273@nixpkgs.nixlore.dev>
References: <18273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-288489175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In retrospect I don't think #18696 was such a good idea and am leaning more to this original PR instead. We've begun using `buildEnv` more now in Nixpkgs, and I've seen cases where the eventual environment got quite big as.

Also, @teh, in your case the proper solution is to patch Theano to hardcode the path to g++ / clang++.
Its a matter of adding at default value [right here](https://github.com/Theano/Theano/blob/master/theano/configdefaults.py#L504) and removing the whole `param` stuff above it.
