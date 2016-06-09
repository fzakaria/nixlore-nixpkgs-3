From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Thu, 09 Jun 2016 15:33:57 +0000
Message-ID: <16090.c224933576@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-224933576
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at your log there is something wrong with the service in my opinion. It seems as if `hostapd` is started and stopped at least 4 times.
I don't think `wantedBy = network.target` is correct. Most certainly `wantedBy = multi-user.target` and `after = network.target` is more accurate. I believe this should be enough so the `sys-subsystem..` ordering can be removed completely.
Can you please check if this works and gets rid of the multiple start/stop messages?
