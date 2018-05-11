From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Fri, 11 May 2018 09:46:43 +0000
Message-ID: <40190.c388316521@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-388316521
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mean `linux_4_4` would become `linuxKernels.linux_4_4` or something like that? Sounds kind of meh to me given that we already have a quite a number of different conventions of referring to different versions of the same package (see https://github.com/NixOS/nixpkgs/issues/17625) and this would bring a yet another convention.

On the source level I do agree there are a number of annoyances. The package set of out-of-tree kernel modules (search for `linuxPackagesFor`) is getting quite big and probably deserves its own file. The list of patches to apply should probably not be in `all-packages.nix`. Not having `linux_4_4` and `linuxPackages_4_4` next to each other in the source is kind of annoying when dropping those packages as you have to remember to hunt for the other occurence 50 lines up/down.
