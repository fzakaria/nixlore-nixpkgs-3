From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: use tmpfiles to setup state directories
Date: Fri, 18 Oct 2019 12:39:16 +0000
Message-ID: <71322.c543720804@nixpkgs.nixlore.dev>
In-Reply-To: <71322@nixpkgs.nixlore.dev>
References: <71322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71322#issuecomment-543720804
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli The `dynamicHosts` config was merged to master in d80292dbd24ab860f30fded9a4e6e21d213eb89f, no PR created.

I'm fine with removing the `nm-setup-hostsdirs` service and the use of `/run/NetworkManager/hostsdirs`, and instead adding an option for configuring which host dirs NetworkManager/dnsmasq should look at. I guess a more sensible name for the option would then be `networking.networkmanager.extraHostsDirs`. It would then be up to the user to configure the directories and their permissions.
