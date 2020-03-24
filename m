From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 24 Mar 2020 17:52:09 +0000
Message-ID: <78648.rc397350043@nixpkgs.nixlore.dev>
In-Reply-To: <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev> <78648.patch.f894883d9d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#discussion_r397350043
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/environment-skel.nix b/nixos/tests/environment-skel.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  testScript = {nodes, ...}: ''
> +    machine.start()
> +    machine.wait_for_unit("default.target")
> +
> +    machine.succeed("test -d /home/testuser/new-directory")
> +    machine.succeed("test -f /home/testuser/new-file")

How about a test asserting that the testuser can delete these things?
