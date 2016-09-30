From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to figure out lm-sensors
Date: Fri, 30 Sep 2016 21:23:35 +0000
Message-ID: <18991.c250855686@nixpkgs.nixlore.dev>
In-Reply-To: <18991@nixpkgs.nixlore.dev>
References: <18991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18991#issuecomment-250855686
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erlandsona: Maybe this configuration.nix file snippet will help you:

``` nix
  # Enable many sensors (try running "sensors" now and see the
  # difference). Module names were found by running "sudo sensors-detect".
  boot.kernelModules = [ "coretemp" "nct6775" ];
```
