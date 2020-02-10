From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 17:54:27 +0000
Message-ID: <79669.c584249420@nixpkgs.nixlore.dev>
In-Reply-To: <79669@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#issuecomment-584249420
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware that's just due to the nature of the nixpkgs WeeChat configuration; you need to ensure WeeChat's Python picks up the necessary package dependencies:

```nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # ...
    (weechat.override {
      configure = {availablePlugins, ...}: with weechatScripts; {
        plugins = with availablePlugins; [
          (python.withPackages (_: weechat-matrix.propagatedBuildInputs))
        ];
        scripts = [ weechat-matrix ];
      };
    })
    weechatScripts.weechat-matrix
  ];
}
```

It would be nicer if this happened automatically, but unless I'm mistaken I think it's orthogonal to this update.
