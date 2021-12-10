From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changes to socket units don't restart
Date: Fri, 10 Dec 2021 14:04:50 +0000
Message-ID: <74899.c991000352@nixpkgs.nixlore.dev>
In-Reply-To: <74899@nixpkgs.nixlore.dev>
References: <74899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74899#issuecomment-991000352
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh one thing to add is that if we stop the service, we can't do that in the regular "stopping the following services:" block but we would rather have to do it in a second stopping round that happens after the activation. If we don't do that, we get an annoying race where it's possible for the service to be activated and to load the old configuration before the activation is actually activated and /etc is rewritten. This should hopefully solve the problem @Ma27 was having with networkd and nixos containers
