From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Sun, 08 Mar 2020 19:40:05 +0000
Message-ID: <70949.c596243601@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-596243601
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @azazel75!

It seems that starting with 19.09 we must configure some input (the empty path list seems to work fine) to make journalbeat work:
```nix
  extraConfig = ''
    journalbeat.inputs:
      - paths: []
  '';
```

I wonder whether we should adopt the default config and/or add it to the example value for `extraConfig`?
