From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Wed, 04 Apr 2018 21:33:19 +0000
Message-ID: <21403.c378752398@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-378752398
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and what about luks and lvm?, which can be nested in either order

for reference, here is how i automate most of my installs:
https://github.com/cleverca22/nix-tests/blob/master/kexec/justdoit.nix#L36
it either
* creates a boot, zfs, and swap partition
* or creates a boot, and luks partition, then uses lvm on the luks to create a zfs and swap LV
boot and swap are of a fixed size, and the zfs takes up the rest

ive also got an unfinished installer project with an older example at https://github.com/cleverca22/nixos-installer/blob/master/installer/gui/bootconfig.cpp#L155
the critical problem i ran into there, is that libparted didnt have any way to get the partition uuid of the partitions it just created, even though it was in full control of creating the uuid's, the api just didnt expose it, which lead to issues correctly identifying the device i need to format
