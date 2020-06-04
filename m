From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel versions 4.4 and 4.10 don't build on nixos-unstable Aarch64
Date: Thu, 04 Jun 2020 03:26:33 +0000
Message-ID: <64916.c638580036@nixpkgs.nixlore.dev>
In-Reply-To: <64916@nixpkgs.nixlore.dev>
References: <64916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64916#issuecomment-638580036
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like "replace all instances of `-mcpu=generic` in files called `Makefile` when the target platform is arm" would be sufficient. From a quick grep in the kernel there's only one instance currently. There are other `-mcpu` options on other platforms that may have poor interactions, but I haven't looked at them in detail.
