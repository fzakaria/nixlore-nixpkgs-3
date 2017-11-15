From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 11:59:38 +0000
Message-ID: <31679.c344571949@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344571949
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a specific profile for gce images in nixpkgs? I could not find one in [nixos/modules/profiles](https://github.com/NixOS/nixpkgs/tree/3855b7977c3f987d6c09bc809e33073d64956f72/nixos/modules/profiles)

We need to somehow make the gce-enabled package default on GCE images (e.g. by creating an overlay and enabling it in GCE config). Just installing the right package is not enough. All the dependent packages would pull the default version from `nixpkgs` and use it instead.
