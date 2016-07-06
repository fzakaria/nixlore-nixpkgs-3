From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Wed, 06 Jul 2016 16:25:19 +0000
Message-ID: <16754.c230826591@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-230826591
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting; I think our `mymachines` configuration is wrong, and that it should come before `dns`. Perhaps try editing that and see if it helps? The idea is that `mymachines` is a "virtual DNS" that uses dbus to speak to machined and figure out what to resolve the machine name to. It should definitely not be necessary to manually modify /etc/hosts.
