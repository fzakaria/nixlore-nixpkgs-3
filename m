From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop ruby 2.4 for 20.03
Date: Wed, 05 Feb 2020 12:17:48 +0000
Message-ID: <79143.c582381039@nixpkgs.nixlore.dev>
In-Reply-To: <79143@nixpkgs.nixlore.dev>
References: <79143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79143#issuecomment-582381039
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a list to keep track of issues that need to be resolved:

- [ ] sonic-pi upstream hasn't been upgraded to a newer Ruby yet, although there seems to be some work in progress at https://github.com/samaaron/sonic-pi/issues/2179 -- So we might have to package a fork/branch if we want this in before the cutoff date. Pinging the maintainers @Phlogistique @kamilchm.
- [ ] chef also depends on 2.4, and is an ancient version. I tried updating it, but ran into issues with omnibus trying to take over `/nix/store`. I can't spend a lot of time on it, so pinging @offlinehacker and @nicknovitski. If nobody wants to take care of the package I'll prepare its deprecation.
