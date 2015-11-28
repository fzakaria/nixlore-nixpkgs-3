From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory
Date: Sat, 28 Nov 2015 21:14:37 +0000
Message-ID: <11331.c160335825@nixpkgs.nixlore.dev>
In-Reply-To: <11331@nixpkgs.nixlore.dev>
References: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331#issuecomment-160335825
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I don't use `--keep-failed`, but have:

``` nix
    nix.extraOptions = ''
      auto-optimise-store = true
      env-keep-derivations = true
      gc-keep-outputs = true
      gc-keep-derivations = true
    '';
```

BTW, is there an option for `--keep-failed` in `configuration.nix`?
