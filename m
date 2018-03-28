From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Wed, 28 Mar 2018 03:03:21 +0000
Message-ID: <36306.c376745371@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-376745371
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ow, sorry for that. Add this one too:

`nix.nixPath = [ "nixpkgs=<path-to-checkout>" "nixos-config=/etc/nixos/configuration.nix" ];`

`git pull --rebase` is only needed some time later when `nixpkgs` release branch gets updated and you want to include these changes in your local checkout without losing the revert.
