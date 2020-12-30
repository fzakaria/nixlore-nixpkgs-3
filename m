From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Wed, 30 Dec 2020 23:35:35 +0000
Message-ID: <71283.c752790717@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-752790717
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, related to the pro audio ecosystem, I just submitted a PR for the package new-session-manager, a linuxaudio project designed to replace non-session-manager, which was never packaged. The packaged gui is a little bit rudimentary, but next on the list is packaging abordejo, the standard frontend for it, which will theoretically work with a lot more applications. If you're interested, I could use a PR review on #107997, or help with packaging abordejo with nuitka and pyqt5, a partially working build can be found on my [package set](https://gitlab.com/6AA4FD/nix-packages).

> AFAICT the main roadblock seems to be that the current jack/-session service should be run under the user and not as a system service in order to get pulse interop.

I think you're right. In the near future I will try to write a VM test configuration and migrate the current jack module to this.
