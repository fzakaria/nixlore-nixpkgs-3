From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Sun, 23 Sep 2018 20:35:28 +0000
Message-ID: <47241.c423845932@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-423845932
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you mean
> ```networking.hosts = lib.mkOptionDefault { ...```
No, this is intended. Any non-default priority will break configs that set `networking.hosts` directly without priority qualifiers. (Which, I expect, most do.)

With my version both
```
  networking.hosts = {
     ...
  };
```
and
```
  networking.hosts = mkForce {
     ...
  };
```
work exactly as before.

> I'd order all IPv4 before IPv6 (or IPv6 before IPv4, it does not matter) instead of current alphanumeric string sort.
> ...

I see, but note that the same issue applies to `master`.

This implementation changes nothing in this regard in the most common use case because digits are `<` than ":" in ASCII order, hence this produces the same `/etc/hosts` as before (+ "127.0.1.1" when `hostName` is not empty).

This can only be an issue if you explicitly add non-zero prefixed IPv6 addresses to `networking.hosts`.

> (It might worth a separate issue/PR...)

In that sense I agree, if that's an actual issue, we can split `cfg.hosts` into IPv4 and IPv6 parts in a separate PR.
