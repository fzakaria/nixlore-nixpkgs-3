From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.3
Date: Sun, 13 May 2018 15:21:01 +0000
Message-ID: <40414.c388634626@nixpkgs.nixlore.dev>
In-Reply-To: <40414@nixpkgs.nixlore.dev>
References: <40414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40414#issuecomment-388634626
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well actually I update mainly to remove the need for rmilter and after patching nixos modules somewhat (and fixing a bug in the core, see #40418) it now works via

```nix
services.rspamd = {
  enable = true;
  workers.proxy = {
    includes = [];
    extraConfig = ''
      milter = yes;
      timeout = 120s;
      upstream "local" {
        self_scan = yes;
      }
    '';
  };
};
```

I didn't test the if it works with the old version of nixos module because I didn't have a working setup with the old version. But I think it should work, as rmilter is deprecated, but not removed in this version.
