From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Tue, 26 Sep 2023 21:15:20 +0000
Message-ID: <39099.c1736312298@nixpkgs.nixlore.dev>
In-Reply-To: <39099@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#issuecomment-1736312298
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting via `udev` (on device appearance) results in the service does not start on `switch-to-configuration switch` being added to the configuration.

It may have a sense to run the service always, using casual `wantedBy = [ "multi-user.target" ];` instead of udev
