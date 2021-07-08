From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HomeAssistant fails to start if using dependencies
Date: Thu, 08 Jul 2021 13:44:21 +0000
Message-ID: <81222.c876451350@nixpkgs.nixlore.dev>
In-Reply-To: <81222@nixpkgs.nixlore.dev>
References: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222#issuecomment-876451350
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be due to a missing dependency for the `mitemp_bt` component. It can be seen here:

https://github.com/NixOS/nixpkgs/blob/c9e5c08eae4c0783c3ee04bf6eae20a9e9120315/pkgs/servers/home-assistant/component-packages.nix#L517

If you are still interested, please do tell, so we might get that dependency packaged. Otherwise this is not really actionable, but rather a generic observation of how our packaging works.
