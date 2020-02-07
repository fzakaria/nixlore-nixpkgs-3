From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution repeatedly prompts for password
Date: Fri, 07 Feb 2020 23:24:12 +0000
Message-ID: <79075.c583658692@nixpkgs.nixlore.dev>
In-Reply-To: <79075@nixpkgs.nixlore.dev>
References: <79075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79075#issuecomment-583658692
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not running gnome. I think this is down to not having gnome-keyring-daemon running. 

I don't expect most gnome application to even run if the keyring is not available. IIRC the Fractal matrix client used to crash instantly on login.

> I guess ideally evolution would arrange for gnome-keyring-daemon to be running if it requires it for its own proper functioning

This could be implemented with an option `programs.evolution.enable`, that will install the package systemwide and enable the keyring service, dconf and whatever gnome needs.
But I'm not sure about this because I don't know to which extent gnome applications are expected to work outside of gnome.
