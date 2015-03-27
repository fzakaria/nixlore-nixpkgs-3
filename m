From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 05:43:14 +0000
Message-ID: <7013.c86834506@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86834506
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel: Much appreciated, thanks.  

Just to clarify, it's not just that some of these packages aren't disabled for Darwin by their `meta.platforms` attributes (most are).  If they are disabled and aren't explicitly set to `null` by the `ffmpeg` expression or in `all-packages.nix` as above, you get an error like so (in the case of `alsaLib`):

```
$ nix-build -A ffmpeg
error: Package ‘alsa-lib-1.0.28’ in ‘/Users/ht/src/nixpkgs/pkgs/os-specific/linux/alsa-lib/default.nix:36’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

But, yes, some of these can and should eventually get fixed on Darwin.  It would be nice to have `ffmpeg` building for Darwin users before that.
