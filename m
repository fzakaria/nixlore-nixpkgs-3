From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Fri, 29 Mar 2019 22:16:08 +0000
Message-ID: <57169.c478165991@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-478165991
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tm-nihonsuki Yes, it would go wherever you used appimage-run previously.

E.g. instead of 

```nix
{ pkgs, ... }: {
  users.users.nihon.packages = with pkgs; [
    appimage-run
  ];
}
```

you would do

```nix
{ pkgs, ... }: {
  users.users.nihon.packages = with pkgs; [
    (appimage-run.override { extraPkgs = p: with p; [ ... ]; })
  ];
}
```
