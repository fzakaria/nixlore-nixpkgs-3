From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Wed, 31 Jul 2019 23:16:05 +0000
Message-ID: <65314.r269329584@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#pullrequestreview-269329584
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suggest adding an assertion like this to provide a much better error message than the generic "Option is used but not defined"

```nix
{
  assertions = [
    {
      assertion = options.system.stateVersion.isDefined;
      message = "`system.stateVersion', which protects against future state migrations, "
        + "is not defined. Set it to its previous default value of \"${cfg.release}\".";
    }
  ];
}
```
