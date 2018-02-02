From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 02 Feb 2018 22:06:20 +0000
Message-ID: <33787.c362721525@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#issuecomment-362721525
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing is perfectly fine. 

As for the `udev` rules, you can create a NixOS module which when enabled adds the rules. You can also have the NixOS module install the package (see `nixos/modules/programs/java.nix` for an example). That way the user can just do something like `programs.digitalbitbox.enabled = true;` to install the package *and* set up the necessary `udev` rules. Of course, this means the package may have limited, if any, use outside of NixOS.
