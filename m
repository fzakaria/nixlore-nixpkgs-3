From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nexus
Date: Thu, 31 Aug 2017 21:36:12 +0000
Message-ID: <28797.rc136454992@nixpkgs.nixlore.dev>
In-Reply-To: <28797.patch.b66fe76843a1@nixpkgs.nixlore.dev>
References: <28797@nixpkgs.nixlore.dev> <28797.patch.b66fe76843a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28797#discussion_r136454992
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nexus.nix b/nixos/tests/nexus.nix
> @@ -0,0 +1,32 @@
> [...]
> +  testScript = ''
> +    startAll;
> +
> +    $server->waitForUnit("nexus");
> +
> +    print $server->execute("sudo -u nexus groups");
> +    $server->mustSucceed("sudo -u nexus groups | grep nexus | grep users");
> +  '';

Could you add a test that actually checks that the Nexus interface is up?
