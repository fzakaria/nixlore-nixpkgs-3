From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Thu, 11 Oct 2018 10:47:53 +0000
Message-ID: <48122.c428909764@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-428909764
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's popular so I moved all the other tools.

There is a new `<nixpkgs/.codeName>` file so it's accessible from the pkgs side. I think we should introduce a `<nixpkgs/version.nix>` that holds the structured data but wanted to avoid breaking backward-compatibility.

`nixos-rebuild-vms` depends on `<nixpkgs/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix>` which is not ideal in terms of data locality but I wanted to avoid breaking backward-compatibility here.
