From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Wed, 20 May 2020 10:07:07 +0000
Message-ID: <87016.c631378848@nixpkgs.nixlore.dev>
In-Reply-To: <87016@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#issuecomment-631378848
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej the problem was that people disabling `nscd` didn't really notice they had their system with a dysfunctional NSS system.

Most code adding to nss modules only did this "optionally" when nscd was enabled (and by doing this, never triggering the assertion). However, there's a lot of places in NixOS where we rely on a functional NSS system, so alerting in these cases by actually triggering the assertion is preferrable.

The suggested error message isn't that clear either on what's preferred now. If we want to avoid people having to read the source, we probably need to be a bit more verbose. What about this? 

> NSS modules from system.nssModules (/nix/store/…) will not be loaded unless nscd is enabled. Disabling nscd is stongly discouraged, as a dysfunctional NSS system breaks features already used in a base NixOS system, such as systemd dynamic user lookups or container hostname resolution. If you really know what you're doing, you can override this by setting `system.nssModules = lib.mkForce [ ];`.

Can you elaborate on usecases to disable nscd? When would one explicitly want to opt in to have broken NSS lookups?
