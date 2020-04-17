From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 12:59:54 +0000
Message-ID: <85026.c615230496@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615230496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I still prefer the single argument function. Having `enabled` argument does nothing to prevent the issues like the [above with unit](https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615093007) and it is cleaner and much closer to other language tooling. If we want to avoid the natural pattern of

```nix
phpPackage =
  master.php.withExtensions
    (extensions:
      master.php.enabledExtensions ++ [ extensions.pdo ]);
```

we can just make the `php` available in the `extensions` argument:

```nix
phpPackage =
  master.php.withExtensions
    (extensions:
      extensions.php.enabledExtensions ++ [ extensions.pdo ]);
```

It rolls of a tongue slightly worse than `python3.pkgs.python` that is available in `python3.withPackages (pkgs: [...])` but I still find it more convenient.

Or even just make the list of enabled extensions available if we do not want to expose `php` there:

```nix
phpPackage =
  master.php.withExtensions
    (extensions:
      extensions.currentlyEnabled ++ [ extensions.pdo ]);
```
