From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: does not have a valid signature for path
Date: Thu, 29 Mar 2018 09:34:54 +0000
Message-ID: <35509.c377179936@nixpkgs.nixlore.dev>
In-Reply-To: <35509@nixpkgs.nixlore.dev>
References: <35509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35509#issuecomment-377179936
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're issue is with invalid signatures. You can provide a signed key through ```NIX_SECRET_KEY_FILE``` and add it as a trusted key.

Alternatively if you just want to disable signature verification, you can do this by adding ```require-sigs = false``` to ```/etc/nix/configuration.nix``` (assuming you're not on NixOS).
