From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.haas-nabucasa: init at 0.29
Date: Wed, 08 Jan 2020 12:57:16 +0000
Message-ID: <75876.c572036092@nixpkgs.nixlore.dev>
In-Reply-To: <75876@nixpkgs.nixlore.dev>
References: <75876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75876#issuecomment-572036092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scriptkiddi can this be moved inside the `pkgs/servers/home-assistant` folder?

As elaborated in https://github.com/NabuCasa/hass-nabucasa/pull/119#issuecomment-572033883, upstream "doesn't care about other ways to run Home Assistant" (except docker and virtualenv install), so we should probably not have it in the curated python package set, but move it to https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix, (with some overrides, so this module doesn't block `acme` version bumps).
