From: "vlstill" <vlstill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Sun, 09 Nov 2014 13:43:12 +0000
Message-ID: <4236.c62303814@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-62303814
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got similar error:

```
Use of uninitialized value $_[0] in substitution (s///) at /nix/store/6qvjjaywj6qf8jn9splpiz9qap01w36w-perl-5.16.3/lib/perl5/5.16.3/File/Basename.pm line 341.
fileparse(): need a valid pathname at /nix/store/w7rgpbyqfcz0xfjhmcn05sp6zig8gx8w-install-grub.pl line 364
```

and found out it was caused by corrupt profile which contained neither nixos-version nor bin/ which are used to detect configuration name, such corrupt profiles should be ignored I'd say.
