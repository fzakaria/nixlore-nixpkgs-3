From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add defaults option
Date: Wed, 15 May 2019 22:49:16 +0000
Message-ID: <49506.c492852607@nixpkgs.nixlore.dev>
In-Reply-To: <49506@nixpkgs.nixlore.dev>
References: <49506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49506#issuecomment-492852607
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do it with this:
```nix
{
  options.security.pam.services = mkOption {
    type = types.loaOf (types.submodule {
      config.text = mkDefault (mkAfter "Some text after everything else");
    });
  };
}
```

I guess it's hard to figure this out though.
