From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Thu, 17 Dec 2026 13:59:30 +0000
Message-ID: <601630.r6392669160@nixpkgs.nixlore.dev>
In-Reply-To: <601630@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#pullrequestreview-6392669160
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome, that's even better!

With these changes, it should also be a lot more readable to use the extra libraries, since you don't need the `previous`, but it'd look like this:

```
pkgs.bitfocus-companion.override {
  extraModuleLibraries = with pkgs; [
    alsa-lib
    libpulseaudio
    pipewire
  ];
}
```
