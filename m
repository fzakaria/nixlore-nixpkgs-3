From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 16:51:34 +0000
Message-ID: <959.c44862131@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44862131
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, vim expressions are pretty individual, I don't see why they should be configured from global state? (/etc)

Something that is missing from nixpkgs (and would benefit both nixos and non-nixos installs) is a de-facto environment variable loader, as well as a standard way of writing personal configuration files.

The first could be as simple as configuration that ends up in etc/profile.d for the profile, and is sourced by /etc/profile + /etc/bash.bashrc on Nixos, and at the users' discretion elsewhere. It could be guarded by the hash against repeated inclusion.

Then should be nixos-options in pkgs that write config files for things like vim and in fact anything that is not very core NixOS. Apache can also run as a regular user...
