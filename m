From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: hp-setup and hp-plugin broken
Date: Sat, 28 Jan 2017 20:12:16 +0000
Message-ID: <21796.c275871583@nixpkgs.nixlore.dev>
In-Reply-To: <21796@nixpkgs.nixlore.dev>
References: <21796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21796#issuecomment-275871583
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything I can do to try to resolve this issue? One big problem appears to be how the traditional paths like /bin/bash are not sed-replaced (according to the error messages I posted). I am not sure why this is the case, as the hplip derivation (https://github.com/NixOS/nixpkgs/blob/beef906d2e0494ac5750e775504d98e34a2dfd4b/pkgs/misc/drivers/hplip/default.nix#L78) appears to perform sed replacements of hardcoded paths to bash, etc. I am not familiar enough with the Nix expression language to spot an obvious problem.
