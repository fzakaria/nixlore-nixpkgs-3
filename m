From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More sensible /run/keys behavior in NixOS
Date: Mon, 20 Jan 2020 22:28:45 +0000
Message-ID: <42344.c576448910@nixpkgs.nixlore.dev>
In-Reply-To: <42344@nixpkgs.nixlore.dev>
References: <42344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42344#issuecomment-576448910
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, stumbled over that just now.

Currently `/run/keys` is owned by `root:root`:

```
drwxr-x---  2 root  root      0 Jan 19 17:03 keys
```

This currently breaks some assumptions in the NixOS module system when not deployed with NixOps (like when deploying with morph, or autoscaling VMs at cloud providers setting up secrets in `/run/keys`).

It'll also become more and more of a problem if we run less services as root, and assume users in the `keys` group have access to some secrets.

I assume we might want to fix permission of the folder by adding a `tmpfiles` rule into nixpkgs - turning 2 of the three lines in nixops into a no-op.

cc @johanot @aanderse @andir @arianvp @zimbatm
