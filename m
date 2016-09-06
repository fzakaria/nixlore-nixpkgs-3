From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to upgrade declarative nixos container.
Date: Tue, 06 Sep 2016 12:13:10 +0000
Message-ID: <12396.c244931481@nixpkgs.nixlore.dev>
In-Reply-To: <12396@nixpkgs.nixlore.dev>
References: <12396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12396#issuecomment-244931481
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be possible after https://github.com/NixOS/nixpkgs/pull/15967
Also, because of https://github.com/NixOS/nixpkgs/pull/16959 you can `nix-env -iA nixpkgs.nixos-container` and recreate the container.

I guess `system.defaultChannel = "https://nixos.org/channels/unstable";` doesn't work in containers. Also, see https://github.com/NixOS/nixpkgs/pull/3021
