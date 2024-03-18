From: "isaacaggrey" <isaacaggrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-generate-config` multi-device file systems: only one luks device entry generated
Date: Mon, 18 Mar 2024 20:02:39 +0000
Message-ID: <44917.c2004838536@nixpkgs.nixlore.dev>
In-Reply-To: <44917@nixpkgs.nixlore.dev>
References: <44917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44917#issuecomment-2004838536
X-GitHub-Login: isaacaggrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also still see this issue. My use case is a laptop with two SSDs that I wanted to run Btrfs on LUKS with a single logical (encrypted) volume for the root directory across the two drives. 

To get something to work,
- I largely followed the stock NixOS guide, [this helpful guide from mt-caret](https://mt-caret.github.io/blog/posts/2020-06-29-optin-state.html) and generated `hardware-configuration.nix`
- I manually modified `hardware-configuration.nix` in the same way specified in @schmittlauch's [post above](https://github.com/NixOS/nixpkgs/issues/44917#issuecomment-493679181) to add the additional physical drive that was not automatically picked up
  - note: I did this in my configuration.nix (wanting to preserve the ability to re-generate the hardware-configuration.nix) but still had to remove the references in the hardware file that I reproduced in configuration.nix, so I still will need to modify that file if/when I choose to regenerate the file

Related - I also looked into [Disko](https://github.com/nix-community/disko), which is a neat tool for declarative disk management, but it also has an issue with btrfs multi-device volumes: https://github.com/nix-community/disko/issues/261
