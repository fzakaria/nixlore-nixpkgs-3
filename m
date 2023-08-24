From: "thelissimus" <thelissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.postgresql does not work without local authentication
Date: Thu, 24 Aug 2023 07:54:31 +0000
Message-ID: <1735.c1691191070@nixpkgs.nixlore.dev>
In-Reply-To: <1735@nixpkgs.nixlore.dev>
References: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735#issuecomment-1691191070
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm, I was able to resolve it like this:

```nix
services.postgresql.authentication = pkgs.lib.mkOverride 10 ''
  local all all              trust
  host  all all 127.0.0.1/32 trust
  host  all all ::1/128      trust
'';
```

However, this config is for my local machine used for development. Idk about setting it up for production.
