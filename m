From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port tests to Python
Date: Tue, 05 Nov 2019 11:04:42 +0000
Message-ID: <72810.rc342502611@nixpkgs.nixlore.dev>
In-Reply-To: <72810.rc342420624@nixpkgs.nixlore.dev>
References: <72810@nixpkgs.nixlore.dev> <72810.rc342420624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72810#discussion_r342502611
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -58,47 +58,63 @@ in {
> [...]
> +    with subtest("manual-authkey"):
> +        server.succeed("mkdir -m 700 /root/.ssh")
> +        server.copy_file_from_host("key.pub", "/root/.ssh/authorized_keys")
> +        server_lazy.succeed("mkdir -m 700 /root/.ssh")
> +        server_lazy.copy_file_from_host("key.pub", "/root/.ssh/authorized_keys")
> +
> +        client.succeed("mkdir -m 700 /root/.ssh")
> +        client.copy_file_from_host("key", "/root/.ssh/id_ed25519")

Yes, I've pushed the changes.
