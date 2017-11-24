From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `VBoxManage hostonlyif remove <adapter>` fails silently, causing `vagrant up` to fail
Date: Fri, 24 Nov 2017 03:45:42 +0000
Message-ID: <25014.c346737223@nixpkgs.nixlore.dev>
In-Reply-To: <25014@nixpkgs.nixlore.dev>
References: <25014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25014#issuecomment-346737223
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had Virtualbox installed in two different ways, which was causing my issue. The solution was to uninstall the user package and put `virtualisation.virtualbox.host.enable = true;` in my `configuration.nix`.
