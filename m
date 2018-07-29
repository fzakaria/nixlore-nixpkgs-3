From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Sun, 29 Jul 2018 13:09:55 +0000
Message-ID: <25485.c408676860@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-408676860
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! An example with a directory would be more common:

```locations."/var/www" =
  let path = /var/www;
  { alias = path;
    extraConfig = ''
      etag off;
      add_header etag "${builtins.substring 11 32 "${folder}"}";
      '';
  }
```
