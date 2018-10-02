From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Tue, 02 Oct 2018 15:35:15 +0000
Message-ID: <42053.c426320671@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-426320671
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a NixOS module that [disables GDM's auto-suspension of the machine](https://gist.github.com/peti/304a14130d562602c1ffa9128543bf38) based on the code from https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-425570100. Just import that module from your `configuration.nix` and run `dconf update` after the new configuration has been activated. This needs nixpkgs @ 1af8f3a980bb8ac92f5c09ac23cca4781571bcd1 or later to work.
