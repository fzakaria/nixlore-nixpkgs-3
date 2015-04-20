From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 20 Apr 2015 16:24:35 +0000
Message-ID: <7357.c94499579@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94499579
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other plugins look fine, but some of them (openconnect IIRC) have UI problems.

So here's the problem: the networkmanager plugins use gnome 3.12 by default, but gtk 3.12 apps look like without a theme (e.g. transparent background) on gnome 3.16. So for the time being people should add a `gnome3 = gnome3_16;` override to have a working UI for the NM plugins on gnome 3.16.

But that means a lot of rebuild. What can we do about it?
1. Either drop gnome 3.12 forever, I'm not willing to maintain it anyway
2. or let networkmanager nixos service use the chosen gnome3 environment, which might make sense anyway
