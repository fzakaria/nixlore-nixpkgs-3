From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Mon, 05 Oct 2026 09:07:37 +0000
Message-ID: <570131.rc4182350874@nixpkgs.nixlore.dev>
In-Reply-To: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r4182350874
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005090737.k3nQeGA8YOlGlYOm9P1YNGQgCg3mnNrrHPZGdzIHQBE@z>

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -167,5 +182,20 @@
> [...]
> +        # If overlay mounted before /.rw-etc, then the upperdir will be hidden
> +        # underneath the mount and this file won't appear
> +        separateRwEtc.succeed("test -e /.rw-etc/upper/persisted")
> +
> +        separateRwEtc.shutdown()
> +        separateRwEtc.start()
> +        separateRwEtc.wait_for_unit("multi-user.target")
> +        assert separateRwEtc.succeed("cat /etc/persisted") == "some-contents"

```suggestion
        separateRwEtc.wait_for_unit("etc.mount")
        t.assertEqual(separateRwEtc.succeed("cat /etc/persisted"), "some-contents", "/etc/persisted has different contents after rebooting")
```
