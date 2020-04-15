From: "lsowen" <lsowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Wed, 15 Apr 2020 20:46:08 +0000
Message-ID: <83219.c614271195@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#issuecomment-614271195
X-GitHub-Login: lsowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dredozubov thank you for taking this on, I for one would really like to have helm2 available, since most of our infrastructure still relies on helm2/tiller.

However, I'm not sure this change will work properly?  If you look at the old helm2 build (https://github.com/NixOS/nixpkgs/blob/a038ae1118a676f956c9cf50b78e6e0144c44266/pkgs/applications/networking/cluster/helm/default.nix), it used `buildGoPackage`, and built `tiller` and `rudder` in addition to `helm`.
