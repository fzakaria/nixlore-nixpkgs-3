From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPhase is not available in nix-shell for buildPythonPackage
Date: Tue, 08 Dec 2015 14:16:41 +0000
Message-ID: <11069.c162893079@nixpkgs.nixlore.dev>
In-Reply-To: <11069@nixpkgs.nixlore.dev>
References: <11069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11069#issuecomment-162893079
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is:

`peti | Profpatsch: The generic builder calls "$configurePhase" if that variable exists and "configurePhase()" otherwise. The shell function exists by default. The variable is defined by Nix iff you define it in your derivation.`
