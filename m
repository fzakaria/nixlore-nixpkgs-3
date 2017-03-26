From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Sun, 26 Mar 2017 21:18:28 +0000
Message-ID: <24288.c289317030@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-289317030
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm that would be quite interesting. Especially how that could work together with NixOps.

We'd need:

1. Generic mechanism to facilitate generating secrets .
2. A way to expose how a secret must be created from a service.
3. Make it possible for NixOps to manage those secrets (generating them on the deploying machine, then storing them in the statefile and on the necessary machines).

Your `mkSecret` function could be extended to take a nixpkgs provided `method` or generic `command`.
```nix
{  
  s1 = mkSecret {  owner = "nginx"; method = "sha256"; };
  secretGeneratorProgram = stdenv.mkDerivation { /* ... */ };
  s2 = mkSecret { owner = "nginx"; command = "${secretGeneratorProgram}/bin/gen > $out"; };
}
```
