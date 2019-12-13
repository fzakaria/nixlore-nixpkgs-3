From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Fri, 13 Dec 2019 23:08:39 +0000
Message-ID: <75138.c565643800@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#issuecomment-565643800
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357840849 broke things.
The package would probably propagate python, but not a python with the package in site-packages. So everything gets patchShebang'd with a plain python. That's what withPackages is for, but we still need the package in buildInputs because it needs the .pc for meson.
