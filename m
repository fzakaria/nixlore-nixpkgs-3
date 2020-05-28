From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package does not consider anymore /etc/php.d/xxx.ini
Date: Thu, 28 May 2020 10:41:37 +0000
Message-ID: <89011.c635262657@nixpkgs.nixlore.dev>
In-Reply-To: <89011@nixpkgs.nixlore.dev>
References: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011#issuecomment-635262657
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim 
```nix
php.buildEnv {
  extensions = { enabled, ... }: enabled;
  extraConfig = "memory_limit=2G";
}
```

@NixOS/php It seems weird to me that one would need to define that the default set should be active by changing the config.

EDIT: Maybe we could have a `php.withConfig` for those who only wants to change the config :thinking:. Then people can use `withExtensions` or `withConfig` if they only want to do one of the actions and `buildEnv` for everything at once.
