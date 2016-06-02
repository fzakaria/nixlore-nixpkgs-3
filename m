From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Thu, 02 Jun 2016 05:22:50 +0000
Message-ID: <15862.c223198183@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-223198183
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
              locations."/" = {
                proxyPass = "http://localhost:3000";
              };
```

I think this buys little versus nginx language:

```
              locations."/" = ''
                proxy_pass http://localhost:3000;
              '';
```

and restricts many location specific options and overrides (I have some rewrites, if's, content_by_lua and so on in locations).

_EDIT_: didn't notice `extraConfig`. So my use case is still simple:

```
              locations."/".extraConfig = ''
                proxy_pass http://localhost:3000;
              '';
```

`locations-options.nix`

> `# This file defines the options that can be used both for the Apache`
> `# main server configuration, and for the virtual hosts.`

Can we support two styles for location configs (via `types.lines` and `types.submodule`)?

Also big +1 for allowing custom location matching strategies, you can now do nice hacks like

```
locations."= /test2".proxyPass = ...
locations."~ /test.*a".proxyPass = ...
```
