From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool won't build
Date: Mon, 16 Feb 2015 20:54:15 +0000
Message-ID: <6247.c74570933@nixpkgs.nixlore.dev>
In-Reply-To: <6247@nixpkgs.nixlore.dev>
References: <6247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6247#issuecomment-74570933
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This block of code in `configuration-common.nix` is causing the problem for me:

```
  # Prevents needing to add security_tool as a build tool to all of x509-system's
  # dependencies.
  x509-system = overrideCabal super.x509-system (drv: {
    patchPhase = ''
      ${drv.patchPhase or ""}
      substituteInPlace System/X509/MacOS.hs --replace security ${pkgs.darwin.security_tool}/bin/security
    '';
  });
```

If I comment it out, the build proceeds, although I'm not sure what I've given up by doing so.  @peti Can you shed any light on this?
