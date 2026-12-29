From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/i2c: add displays.enable option, use it in dux-shell and ddccontrol
Date: Tue, 29 Dec 2026 09:33:34 +0000
Message-ID: <608695.r6542659641@nixpkgs.nixlore.dev>
In-Reply-To: <608695@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695#pullrequestreview-6542659641
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit separation is pretty good, however, I find the structure of the suggested options a bit confusing. How about:

```nix
hardware.i2c = {
  enable = lib.mkEnableOption ...;
  scopes = # either "all" or [ "displays" ] or `[]`
};
```

When I contributed the latest changes to the i2c module, I didn't know I was giving too much permissions to my user, so thanks for this PR! Then in the implementation, the `servuces,udev.packages` will simply be set according to the `cfg.scopes`. The above design makes it a bit more ergonomic and makes the potential future addition of i2c scopes easier to be changed.
