From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Thu, 22 Jun 2017 06:17:55 +0000
Message-ID: <26754.c310286417@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-310286417
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the following:

```nix
{
  environment.systemPackages = [
    (pkgs.vim_configurable.customize {
      vimrcConfig.customRc = ''
        " here goes your configuration
      '';
    })
  ];
}
```
