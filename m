From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Fri, 17 Feb 2017 15:51:56 +0000
Message-ID: <22890.c280686767@nixpkgs.nixlore.dev>
In-Reply-To: <22890@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#issuecomment-280686767
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this code requires you add the exception and then override:

```
{
  permittedInsecurePackages = [
    "foobar-v0.5"
  ];

  packageOverrides = pkgs: rec {
    foobar2 = pkgs.foobar.overrideAttrs (x: {
      name = "foobar-v2";
      meta.knownVulnerabilities = [];
    });
  };
}
```

but I can then install foobar2 without a warning.
