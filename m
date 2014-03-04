From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Tue, 04 Mar 2014 21:42:38 +0000
Message-ID: <1875.c36681733@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-36681733
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this is why when you define these options in the module:

```
     DEVKMEM? n
     (...)
     XEN? n
```

... they don't get ignored or error out, even though they are already defined in `pkgs/os-specific/linux/kernel/common-config.nix` :-)
