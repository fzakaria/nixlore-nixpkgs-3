From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Wed, 16 Sep 2020 16:17:50 +0000
Message-ID: <59901.c693513156@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-693513156
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen this in the curaLulzbot package too, and will be interested in whatever solution is landed on.

I have completely missed this comment.  We now have a workaround in the [cura package](https://github.com/NixOS/nixpkgs/blob/37379c0215c2f9296db7189cef2bdc74c6af2138/pkgs/applications/misc/cura/default.nix#L33-L36) by setting the `OMP_NUM_THREADS` environment variable to 1:
```nix
makeWrapperArgs = [
  # hacky workaround for https://github.com/NixOS/nixpkgs/issues/59901
  "--set OMP_NUM_THREADS 1"
];
```
