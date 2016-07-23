From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sat, 23 Jul 2016 11:01:39 +0000
Message-ID: <16132.c234712500@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-234712500
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dislike that this removes `services.phpfpm.poolConfigs` without an explanation why (in the commit message). Nor does it provide a way to guide users towards the new interface:

```
$ nixos-rebuild ...
building Nix...
building the system configuration...
error: The option `services.phpfpm.poolConfigs' defined in `/etc/nixos/modules/nextcloud.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
```

IMHO, configuration.nix files should _work_ in both stable and unstable. Deprecate an interface in release N+1, remove the interface in release N+2.
