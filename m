From: "sneak" <sneak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 10 Oct 2020 13:55:19 +0000
Message-ID: <6899.c706552795@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-706552795
X-GitHub-Login: sneak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  config.environment.systemPackages = with pkgs; [
    ...
  ]
   ++ builtins.filter (p: lib.isDerivation p && !(p.meta.broken or false)) (builtins.attrValues kdeApplications)
   ++ builtins.filter (p: lib.isDerivation p && !(p.meta.broken or false)) (builtins.attrValues kdeFrameworks)
   ++ builtins.filter (p: lib.isDerivation p && !(p.meta.broken or false)) (builtins.attrValues plasma5);
```

This is what I've used presently.
