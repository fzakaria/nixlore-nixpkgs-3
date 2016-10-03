From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] modules: optionSet -> submodule
Date: Mon, 03 Oct 2016 03:27:57 +0000
Message-ID: <18511.c251019564@nixpkgs.nixlore.dev>
In-Reply-To: <18511@nixpkgs.nixlore.dev>
References: <18511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18511#issuecomment-251019564
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks evaluation of my network configuration, specifically 78858f2f8d8ba3ae792f8be929a7ff3d5783d048 is the bad commit.

The error thrown is
```
The option `systemd.network.networks.ethernet-static.address' defined in `<unknown-file>' does not exist.
```
Here is a sanitized version of the relevant portion of my config:
```
systemd.network = {
  enable = true;
  networks = {
    ethernet-static = {
      matchConfig.Name = "e*";
      gateway = [ /* redacted */ ];
      address = [/* redacted */ ];
      dns = [ /* redacted */ ];
    };
  };
};
```
I have no idea how `optionSet`/`submodule` works, so I don't know how to debug this.
