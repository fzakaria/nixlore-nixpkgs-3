From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Tue, 05 Jun 2018 16:48:37 +0000
Message-ID: <41034.c394781068@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-394781068
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mnacamura  "Have you inspected the chroot environment?" I think those issues are caused because of some issues in the `buildFHSEnv` function, I already found a bug, but haven't submitted a PR (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/env.nix#L26 `multiPkgs` doesn't default to `null` and `null != []`, so all the packages are `multiBuild`). But it shouldn’t be related to this.
