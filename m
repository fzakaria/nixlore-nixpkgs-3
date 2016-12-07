From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Wed, 07 Dec 2016 02:28:56 +0000
Message-ID: <20959.c265337493@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265337493
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd try something like
```
pwnableRuby = super.ruby.overideAttrs (attrs: {
  postFixup = ''
    paxmark m $out/bin/ruby
   '';
});
```
where `super` refers to the original package set. Then it's a matter of making gitlab use that ruby variant.

If you get something working, please submit a PR that describes the general procedure to the grsecurity chapter in the manual.
