From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 22:33:49 +0000
Message-ID: <26668.c309592375@nixpkgs.nixlore.dev>
In-Reply-To: <26668@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#issuecomment-309592375
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working great for me, but I want to use `erlangR19` globally and I feel like this override is wrong or a bit clunky:

```nix
{
  nixpkgs.config.packageOverrides = pkgs: rec {
    beam = pkgs.beam // rec {
      interpreters = pkgs.beam.interpreters // {
        erlang = pkgs.beam.interpreters.erlangR19;
      };
      packages = pkgs.beam.packages // {
        erlang = pkgs.beam.packagesWith interpreters.erlang;
      };
    };
  };
}
```

Prior to the generalization, I just did this:

```nix
{
  nixpkgs.config.packageOverrides = pkgs: rec {
    erlang = pkgs.erlangR19;
  };
}
```

Maybe you can show me a better a way and maybe we can add that to the docs.
