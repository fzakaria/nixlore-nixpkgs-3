From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Tue, 18 Sep 2018 18:24:44 +0000
Message-ID: <46846.c422497902@nixpkgs.nixlore.dev>
In-Reply-To: <46846@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#issuecomment-422497902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's typically not possible to run a Qt application from the store, because Qt applications are impure, that is, they check for certain things in your `nix-profile`. Install it with e.g. `nix-env` and see what happens. Note it may still fail when the Qt version is different from the one installed system-wide.
