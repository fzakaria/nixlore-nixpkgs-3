From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Thu, 16 Aug 2018 14:12:29 +0000
Message-ID: <34796.c413559672@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-413559672
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR was merged in.

This means that now you can set the following configuration options in your `/etc/nixos/configuration.nix` in order to have the Oracle VirtualBox ExtensionPack installed automatically:

```nix
{
  nixpkgs.config.allowUnfree = true;
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
}
```

This will, however, cause VirtualBox to be compiled from scratch.

It would be nice if someone sent a PR to VirtualBox allowing the location of the Extension Pack to be specified by an environment variable, as described above.
