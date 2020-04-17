From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 05:46:48 +0000
Message-ID: <85026.c615055358@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615055358
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Then it's actually very easy, instead of having the `environment.etc."unit-php72.ini".text` blocks you can do the following:

```
...
"options": { "file": "${customPhp}/lib/custom-php.ini" }
...
```

And make sure to define `customPhp` with the exensions you need:
```nix
let
  customPhp = php.withExtensions (e: php.enabledExtensions ++ [
    e.apcu e.imagick e.memcached e.event e.protobuf 
  ]);
in customPhp
```
