From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: do not clean certificates in ws-certs.d
Date: Tue, 29 Dec 2026 14:39:40 +0000
Message-ID: <601551.rc5087082251@nixpkgs.nixlore.dev>
In-Reply-To: <601551.patch.c4fb35c43a17@nixpkgs.nixlore.dev>
References: <601551@nixpkgs.nixlore.dev> <601551.patch.c4fb35c43a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601551#discussion_r5087082251
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockpit.nix b/nixos/tests/cockpit.nix
> @@ -225,6 +225,11 @@ in
>      # Port open is not enough: cockpit-ws may still be finishing startup.
>      server.wait_until_succeeds("curl -k https://127.0.0.1:7890 -o /dev/null")
>  
> +    with subtest("certificates in /etc/cockpit/ws-certs.d are not cleaned up"):
> +        server.succeed("touch /etc/cockpit/ws-certs.d/0-test.cert")
> +        server.succeed("systemd-tmpfiles --clean")
> +        server.succeed("test -e /etc/cockpit/ws-certs.d/0-test.cert")

Why not check the generated certificate instead:
```suggestion
        server.succeed("systemd-tmpfiles --clean")
        server.succeed("test -e /etc/cockpit/ws-certs.d/0-self-signed.cert")
```

Because `0-test.cert` would be left in place, which sorts after `0-self-signed.cert`. `cockpit` would then select it the next time it starts and fail because there is no `0-test.key`.
