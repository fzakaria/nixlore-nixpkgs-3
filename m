From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat-matrix: no module named Logbook
Date: Tue, 11 Feb 2020 17:59:18 +0000
Message-ID: <79646.c584769178@nixpkgs.nixlore.dev>
In-Reply-To: <79646@nixpkgs.nixlore.dev>
References: <79646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79646#issuecomment-584769178
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, this is what I had to do to get things running. Not sure if there's a cleaner way, or if we should address this from the packaging side, but I'll close for now.

```nix
{ pkgs, config, ... }:
let 
  weechat = pkgs.weechat.override {
  configure = {availablePlugins, ...}: with pkgs.weechatScripts;
  {
     plugins = with availablePlugins; [
         (python.withPackages (_: [ weechat-matrix ]))
        ];
    scripts = [ weechat-matrix];
  };
};
in
{
    home.packages = [weechat];
}
```
