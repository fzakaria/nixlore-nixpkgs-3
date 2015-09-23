From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Wed, 23 Sep 2015 18:07:03 +0000
Message-ID: <9215.c142683226@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-142683226
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I had some time and played around a little bit with installation on Darwin and found out the culprit.
The culprit was that before installation I set: build-use-chroot = true in /etc/nix/nix.conf to enable Darwin Sandboxes and it was causing the installation to fail. When I removed that file - installation succeeded. 

So this bug should be closed or this is an actual bug with Darwin Sandboxes?
