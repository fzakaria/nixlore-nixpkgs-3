From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 11:13:57 +0000
Message-ID: <85026.c615188714@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615188714
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz consider the following configuration:
```
let
  master = import /home/aaron/nixpkgs {}; # a checkout of this branch
in
...
services.httpd = {
  enable = true;
  enablePHP = true;
  adminAddr = "foo@bar.baz";
  phpPackage = master.php.withExtensions (e: with e; [ pdo ]);
  ...
};
```

I get the this error:
```
~/nixpkgs> nixos-rebuild build                                                                                                                                                                      
building Nix...
building the system configuration...
error: attempt to call something which is not a function but a list, at /home/aaron/nixpkgs/pkgs/development/interpreters/php/default.nix:62:21
(use '--show-trace' to show detailed location information)
```

Any ideas?
