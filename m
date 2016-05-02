From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Mon, 02 May 2016 23:56:20 +0000
Message-ID: <14697.c216398982@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-216398982
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I had to put the LD_LIBRARY_PATH export directly into the stage 2 init script.

@cruegge, how did you do this? I tried adding this to my configuration.nix:

```
  boot.postBootCommands = ''
    export LD_LIBRARY_PATH=${pkgs.sssd}/lib
  '';
```

The environment variable doesn't seem to be inherited by systemd. How did you modify the stage2 init script to make this work? Thanks!
