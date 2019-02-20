From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Wed, 20 Feb 2019 13:09:09 +0000
Message-ID: <55807.c465566879@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-465566879
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @AMDphreak I'm glad @ivan could help you. Maybe you would like to send a PR improving our fine manual? w.r.t. @ivan's example having `,`s I assume you found the solution to that based on the List example in the NixOS manual:

> boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];

With regards to other mounting behavior, looks like we have them documented here: https://nixos.org/nixos/manual/options.html#opt-fileSystems._name__.options

Hope this helps.

P.S. Pretty sure Linux's default behavior can't be described as idiotic in this case. Please don't be rude in our issue tracker, it is unnecessary and unwanted.
