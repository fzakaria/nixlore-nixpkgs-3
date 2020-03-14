From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: Error first init mysql databases
Date: Sat, 14 Mar 2020 23:15:42 +0000
Message-ID: <82428.c599146484@nixpkgs.nixlore.dev>
In-Reply-To: <82428@nixpkgs.nixlore.dev>
References: <82428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82428#issuecomment-599146484
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withoutClient` is an argument that is only available for the `mariadb` derivation, and is not exposed in `all-packages.nix` - so it's hard people stumble over this by accident. They need to explicitly set a global package override.

Also,

> '/nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql': No such file or directory

as error message by itself should already be clear enough, especially when looking at the system configuration.

I don't consider this a bug. It works as intended - if you override mysql globally to not contain the client components, you'd have to expect client operations to fail.


@Izorkin, given you added `withoutClient` by yourself in c8488b913a285b72bb9dc090f2903762b11ac9ce, and it doesn't really work properly anyways, what about removing that argument?
