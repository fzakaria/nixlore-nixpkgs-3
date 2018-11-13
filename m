From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DNS resolutions with NixOS + NetworkManager
Date: Tue, 13 Nov 2018 16:16:41 +0000
Message-ID: <50290.c438327283@nixpkgs.nixlore.dev>
In-Reply-To: <50290@nixpkgs.nixlore.dev>
References: <50290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50290#issuecomment-438327283
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/50316 probably fixes this :)

_Edit_: Currently not but could fix it if we also disable the `hosts` cache. We could think about it.

Disabling `nscd` is not recommended as it will break loading of necessary nss modules.  It will break `DynamicUser` support in systemd and will break setting the hostname at boot correctly, and break referring to  systemd containers by container name.
