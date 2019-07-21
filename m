From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman doesn't work well
Date: Sun, 21 Jul 2019 09:23:28 +0000
Message-ID: <65202.c513538016@nixpkgs.nixlore.dev>
In-Reply-To: <65202@nixpkgs.nixlore.dev>
References: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202#issuecomment-513538016
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add the required etc configuration files to your `environment`:
```
{ config, pkgs, ... }:
{
  environment = {
    etc."containers/registries.conf".text = import ./etc/containers/registries.nix {};
    etc."containers/policy.json".text     = import ./etc/containers/policy.nix {};
  };
}
```
I use nix for generating my configuration in `/etc`, e.g. 
```
{}:''
[registries.search]
registries = ['docker.io', 'quay.io', "gcr.io", "eu.gcr.io"]
''
```
