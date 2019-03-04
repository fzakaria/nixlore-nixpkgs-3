From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add warning for ineffective nixpkgs config
Date: Mon, 04 Mar 2019 21:40:44 +0000
Message-ID: <56322.r210381808@nixpkgs.nixlore.dev>
In-Reply-To: <56322@nixpkgs.nixlore.dev>
References: <56322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56322#pullrequestreview-210381808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's warnings for things like that:
```nix
{
  # ...
  config = {
    # ...
    warnings = mkIf (config.nixpkgs.config.virtualbox.enableExtensionPack or false)
      "'nixpkgs.virtualbox.enableExtensionPack' has no effect, please use 'virtualisation.virtualbox.host.enableExtensionPack'";
  };
}
```
