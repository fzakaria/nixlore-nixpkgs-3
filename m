From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sun, 26 Jan 2020 15:40:15 +0000
Message-ID: <76420.c578513868@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-578513868
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @babariviere fwiw I'm using home-manager and manage my config in my home-manager. So I got it setup at `~/.config/nixpkgs/config.nix`. But idk, maybe it because I'm using my `nixpkgs` separate from OS channel (I use niv to manage my nixpkgs).

Oh that's why! In your default.nix, there is an import for nixpkgs. You can override config and accept license, e.g:

```nix
import nixpkgs {
  config = {
    android_sdk.accept_license = true;
  };
}
```
