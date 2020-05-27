From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rescuetime in stable is broken because of hash-mismatch
Date: Wed, 27 May 2020 08:34:59 +0000
Message-ID: <87226.c634514330@nixpkgs.nixlore.dev>
In-Reply-To: <87226@nixpkgs.nixlore.dev>
References: <87226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87226#issuecomment-634514330
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the error you are mentioning this one, that currently happens on 20.03 but not on unstable here?
```
trying https://www.rescuetime.com/installers/rescuetime_current_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2885k    0 2885k    0     0  1213k      0 --:--:--  0:00:02 --:--:-- 1214k
hash mismatch in fixed-output derivation '/nix/store/baagn0635kzfy61nwfvvk29ac8wz276m-rescuetime-installer.deb':
  wanted: sha256:1a6pc8vi2ab721kzyhvg6bmw24dr85dgmx2m9j9vbf3jyr85fv10
  got:    sha256:1njxsh601d0p6n0hxv44gcg8gd43xwym83xwqba26vj6xw82bknv
```

If so, would you be interested in sending a PR for fixing this? Removing the hash check is not really possible in nixpkgs (as it would make things impure), but it should be enough to use archive .deb files near the top of `pkgs/applications/misc/rescuetime/default.nix` and then to fix the hashes there, as you suggest :)
