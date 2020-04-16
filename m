From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-run` for `nixos-container run` again
Date: Thu, 16 Apr 2020 22:42:28 +0000
Message-ID: <83432.c614933742@nixpkgs.nixlore.dev>
In-Reply-To: <83432@nixpkgs.nixlore.dev>
References: <83432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83432#issuecomment-614933742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing those insights! Interestingly this breaks the config-activation when using the `container`-backend in `nixops`, but works fine when activating a new configuration for a `.nspawn`-unit as demonstrated in #84608.

Since this issue reproducibly fixes the config-activation for `nixops`, we may want to think of a solution for `20.09` that covers use-cases for this as far as possible. I'm currently working on improved `nspawn-containers` for the sake of improved `networkd`-integration (#69414), so when we have a draft to discuss, we can decide how to proceed with nixos-containers IMHO :)
