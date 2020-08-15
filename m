From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 15 Aug 2020 12:58:26 +0000
Message-ID: <87973.c674393640@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#issuecomment-674393640
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the user input can be type-checked

I'd rather have the zone checked by a DNS server (during build time of the configs).

Overall it's perhaps a personal preference of not introducing yet another format unless there's some significant benefit, but I might be a little biased due to knowing the zonefile format (though I know lots of nix as well).

> Also: This format works quite nicely with more complex setups

I'm not sure whether it's such a big difference; I think nix is quite good with string manipulation, though perhaps those functions are a little more cumbersome:
```nix
lib.concatMapStringsSep "\n" (x: "${x.hostName} A ${x.ipAddress}")
```
