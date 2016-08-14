From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sun, 14 Aug 2016 18:52:55 +0000
Message-ID: <4004.c239689736@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-239689736
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there seems to be an issue with this. If `nix.useSandbox` (formerly known as `nix.useChroot`) is set, `ssh-config-file` won't be reachable from the build process, and building by will fail with something like `Can't open user config file /path/to/ssh-config-file: No such file or directory`. As soon as `nix.useSandbox` is disabled, everything work as @Gabriel439 described. 

To make this work, I think that `fetchgitPrivate` needs to take `ssh-config-file` and `ssh-auth-sock` as input parameters for overriding the current behavior. I'll try this now and submit a pull-request afterwards if it works.
