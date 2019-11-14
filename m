From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix build on darwin
Date: Thu, 14 Nov 2019 09:11:40 +0000
Message-ID: <73379.c553795325@nixpkgs.nixlore.dev>
In-Reply-To: <73379@nixpkgs.nixlore.dev>
References: <73379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73379#issuecomment-553795325
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm trying to test this but I guess I'm messing up the overlay?

```
self: super:
{ mpv = super.callPackage ~/src/nixpkgs/pkgs/applications/video/mpv/default.nix {};
  sndio = super.callPackage ~/src/nixpkgs/pkgs/misc/sndio/default.nix {};
}
```

Error when building is `error: cannot coerce a function to a string, at /nix/store/4b1b8qzvpp69lb12s3pv9qdz753rwqwj-nixpkgs-20.03pre201329.f1682a7f126/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11`.
