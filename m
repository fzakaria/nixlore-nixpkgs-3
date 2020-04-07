From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib is missing GSettings
Date: Tue, 07 Apr 2020 13:15:14 +0000
Message-ID: <25351.c610379582@nixpkgs.nixlore.dev>
In-Reply-To: <25351@nixpkgs.nixlore.dev>
References: <25351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25351#issuecomment-610379582
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just solved this error in an end user application - https://github.com/NixOS/nixpkgs/pull/84449 The solution is to use `wrapGAppsHook` which adds something like this to the wrapper:

```
export XDG_DATA_DIRS='/nix/store/nwksqszw0dakmizrrlql9pamcf39vnxg-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14:/nix/store/slmsmbyfgf1rqj9rp6s1y33cqaz8q203-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/nwksqszw0dakmizrrlql9pamcf39vnxg-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14:/nix/store/slmsmbyfgf1rqj9rp6s1y33cqaz8q203-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/92p57svcsqgwa5fgb8z9qg7m7r66nx7a-guvcview-2.0.6/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```

To solve this issue in the context of using matplotlib is somewhat challenging because matplotlib is a library - what exactly would we wrap? https://github.com/NixOS/nixpkgs/pull/83321 is exactly what we need.
