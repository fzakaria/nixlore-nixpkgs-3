From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Sat, 10 Dec 2016 13:39:20 +0000
Message-ID: <20959.c266208916@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-266208916
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest solution is perhaps to pass a modified ruby via the top-level gitlab binding, as in
```nix
let
gitlab = callPackage ... { ruby = ruby.overrideAttrs (attrs: /* ... */); }
```
