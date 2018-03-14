From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Wed, 14 Mar 2018 16:54:35 +0000
Message-ID: <36806.c373095538@nixpkgs.nixlore.dev>
In-Reply-To: <36806@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#issuecomment-373095538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau The dependencies' versions should be pinned in another way. We do not want to have multiple version inside the `pythonPackages` prefix. Have a look at https://github.com/NixOS/nixpkgs/blob/staging/pkgs/servers/home-assistant/appdaemon.nix for how to do it correctly.
Please open another PR that removes the added `pythonPackages` and uses `packageOverrides` instead.

/cc @FRidh
