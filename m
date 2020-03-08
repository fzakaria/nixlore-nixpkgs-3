From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Sun, 08 Mar 2020 16:22:36 +0000
Message-ID: <80582.c596223297@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-596223297
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we need here is a new module system feature. Being able to define unspecified options is more generally useful. For example
 - as an upgrade path from `types.attrsOf types.unspecified` to `types.submoduleWith`
 - as a better `extraConfig` https://github.com/NixOS/rfcs/pull/42. @Infinisil 

By supporting it in the module system, we don't have to maintain one or more hacky reimplementations of this feature.
