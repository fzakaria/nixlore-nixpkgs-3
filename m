From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 23:51:59 +0000
Message-ID: <23026.c294257452@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294257452
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy requested another review. I think this is basically ready, except for @dezgeg's RAM concern which I'd like to address in a separate commit, and will write another VM test for limited RAM to check it. All installer tests currently pass.

One thing I noticed after rebasing onto master (perhaps it was happening before too?) is that the `grub1` test prints out a bunch of disconcerting segfaults, but then passes anyway: http://lpaste.net/7158756514360983552. I don't think it has anything to do with this commit, but it doesn't make me feel great.
