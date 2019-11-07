From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Thu, 07 Nov 2019 19:17:07 +0000
Message-ID: <70905.c551223357@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-551223357
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem with the node name mismatch is still there -- the test case will need something like `services.kubernetes.proxy.hostname = machineName + "." + domain;` -- and a release note to go with it in order to explain that people upgrading to 20.03 will need to take care to ensure that this change doesn't break their setup.

I think everything else looks okay.

You should be able to run the test commands I gave you on any non-virtualized Linux with Nix where you have access to virtualization. Let me know if you need help with that. For virtualized Linuxen, I suspect you don't have the necessary hardware access.
