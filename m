From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 13:04:17 +0000
Message-ID: <31679.c344586198@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344586198
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Sent you an email. I think it is made unnecessarily complicated. Basically one needs to pass the right config to [nixos/lib/make-disk-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix) and the result is the gce image. 

@lufia This won't be fixed immediately in the master branch. You can build `google-cloud-sdk` without `google-compute-engine`, I checked. I can make an temporary overlay (repo) containing the fixed package from which you can build if need be.
