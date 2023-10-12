From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Thu, 12 Oct 2023 21:48:22 +0000
Message-ID: <15417.c1760408909@nixpkgs.nixlore.dev>
In-Reply-To: <15417@nixpkgs.nixlore.dev>
References: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417#issuecomment-1760408909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This method is used for declarations since
- https://github.com/NixOS/nixpkgs/pull/249243

It could perhaps be applied more broadly, although one caveat is that it wouldn't work well for generated modules such as those produced by `mkRenamedOptionModule`. For those `_file` propagation works rather well. Perhaps `_file` propagation should be opt-in, so that generated modules can select that behavior through a new module attribute.
