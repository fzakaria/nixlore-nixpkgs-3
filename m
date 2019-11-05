From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port tests to Python
Date: Tue, 05 Nov 2019 07:57:34 +0000
Message-ID: <72810.rc342420624@nixpkgs.nixlore.dev>
In-Reply-To: <72810.patch.b786c1be0463@nixpkgs.nixlore.dev>
References: <72810@nixpkgs.nixlore.dev> <72810.patch.b786c1be0463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72810#discussion_r342420624
X-GitHub-Login: flokli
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

`client.succeed` should return the command output. Could you try generating the key on the client, read the pubkey in the test script, and copy it to the server that way?
