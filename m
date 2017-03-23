From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustUnstable isn't built by hydra
Date: Thu, 23 Mar 2017 21:05:58 +0000
Message-ID: <16526.c288859725@nixpkgs.nixlore.dev>
In-Reply-To: <16526@nixpkgs.nixlore.dev>
References: <16526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16526#issuecomment-288859725
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Looks like we can close this now :smile:.

https://github.com/NixOS/nixpkgs/blob/8ddfbe34bcfc9ab5abe36a53117af9be69423732/pkgs/top-level/aliases.nix:
```
rustUnstable = rustNightly; # added 2016-11-29
```

And `rustNightly` should be build by Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/rustNightly.rustc.x86_64-linux/all?page=1

Latest build: https://hydra.nixos.org/build/50745520 (~4h ago).
