From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Tue, 05 May 2020 09:01:32 +0000
Message-ID: <85368.c623940109@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-623940109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also use this to override the systemd provided file with an empty one:

```nix
environment.etc."tmpfiles.d/home.conf".source = 
  lib.mkForce (pkgs.writeText "dummy" "");
```

No warnings generated in this case.
