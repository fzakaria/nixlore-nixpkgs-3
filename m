From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857379@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857379
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.q1kAJ9mwvRCEIX6OJCKZEjYD_d3g6WsqeDxcmFsCvTU@z>

> diff --git a/nixos/modules/services/web-apps/openlist.md b/nixos/modules/services/web-apps/openlist.md
> @@ -0,0 +1,134 @@
> [...]
> +
> +On first start, an initial random admin password is printed to the journal:
> +
> +```shell
> +journalctl -u openlist --no-pager | grep -i "initial password"
> +```
> +
> +Log in with it and set a new password in the web interface.

openlist uses a web setup wizard on first start:

```suggestion
On first start, open `[http://[::1]:5244](http://[::1]:5244)` in a browser to complete the web
setup wizard and create the initial administrator account.
```
