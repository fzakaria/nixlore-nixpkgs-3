From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Thu, 21 May 2020 19:24:36 +0000
Message-ID: <79258.c632297354@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-632297354
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anbox as a whole heavily relies on Snap.

Even something as essential as activating verbose logging is hidden behind an obscure environment variable which gets set by a script Snap initialises its container with when snap is run in a certain way instead of providing a cli flag.

Snap is the only distribution the upstream devs care to support. It's reasonable from a dev perspective but...*ugh*

Fwiw I got Anbox to work\* in unstable (and on 20.03 with #88437) with networking and everything, so I think this issue is resolved.   
Could anyone confirm whether it works on their machine aswell? I use Networkmanager though, so it'd probably be useful to get at least one report from someone who uses a different method of network configuration.

\* It doesn't work well but I think that's an upstream issue, not a Nix one.
