From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: generate updateMicrocode
Date: Fri, 02 Nov 2018 16:31:34 +0000
Message-ID: <33018.c435437270@nixpkgs.nixlore.dev>
In-Reply-To: <33018@nixpkgs.nixlore.dev>
References: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-435437270
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like this to default to `config.hardware.enableRedistributableFirmware` (microcode essentially is firmware).

> Especially since it would be generated at installation time. Accompanied with the right comment, users who really want to have outdated CPUs will be notified and can delete one line. (well two with the comment).

`hardware-configuration.nix` isn't supposed to be edited, it should just use `lib.mkDefault` so that user can override it in their config.
