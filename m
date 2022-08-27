From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prebuilt lxc/lxd images of nixos?
Date: Sat, 27 Aug 2022 20:50:56 +0000
Message-ID: <43781.c1229264858@nixpkgs.nixlore.dev>
In-Reply-To: <43781@nixpkgs.nixlore.dev>
References: <43781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43781#issuecomment-1229264858
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are hydra jobs that can be used to import a new image:
* https://hydra.nixos.org/job/nixos/release-22.05/nixos.lxdImage.x86_64-linux
* https://hydra.nixos.org/job/nixos/release-22.05/nixos.lxdMeta.x86_64-linux

I believe `security.nesting: true` is required, and you'll have to manually configure the container for now.

The distrobuilder config requires more work to get going. [matthewbauer has made an attempt](https://github.com/matthewbauer/distrobuilder/tree/add-nixos-support), and [so have I](https://github.com/lxc/distrobuilder/compare/master...adamcstephens:distrobuilder:nixos?expand=1). Neither are complete.
