From: "probitlabs" <probitlabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding KDE's KTouch typing tutor
Date: Sat, 09 Feb 2019 20:01:20 +0000
Message-ID: <36984.c462074725@nixpkgs.nixlore.dev>
In-Reply-To: <36984@nixpkgs.nixlore.dev>
References: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984#issuecomment-462074725
X-GitHub-Login: probitlabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner Thank you for clearing things up. Picking the package from stable works:

```
[I] # nix-channel --add https://nixos.org/channels/nixos-18.09 stable; and nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
stable https://nixos.org/channels/nixos-18.09
[I] # nix-channel --update stable
unpacking channels...
created 5 symlinks in user environment
[I] # nix-env -qaP .\*ktouch.\*
stable.kdeApplications.ktouch  ktouch-18.08.0
```

Took some time to fetch some dependencies again on install, but the executable starts.
