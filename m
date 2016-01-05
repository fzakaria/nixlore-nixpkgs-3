From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Add gssapi patch used by other major distros
Date: Tue, 05 Jan 2016 11:14:25 +0000
Message-ID: <12079.c168974375@nixpkgs.nixlore.dev>
In-Reply-To: <12079@nixpkgs.nixlore.dev>
References: <12079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12079#issuecomment-168974375
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest the following compromise:
1. Add a flag `withGssapiPatches` that selectively enables/disables whether this patch is applied to the build.
2. Let that flag default to the value of `withKerberos` so that users who request Kerberos get that patch included by default and users who don't request Kerberos won't get that patch applied.
3. The logic from (2) would include the patch in `openssh_with_kerberos` by default. I would not bother adding yet another top-level attribute. Instead, users who want Kerberos support but who don't want the GSSAPI patch can simply specify an appropriate override in their `~/.nixpkgs/config` or `configuration.nix` files.

Personally, I'd be prepared to merge the patch if that logic were implemented.
