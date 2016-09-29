From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Thu, 29 Sep 2016 13:37:12 +0000
Message-ID: <19054.c250467922@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250467922
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to solve this is to set xterm to false:

``` nix
{
  services.xserver.desktopManager.xterm.enable = false;
}
```

is this intended behavior, and the behavior from 16.03 / 15.09 is a bug? or is there a bug in that i3 should set xterm to false?
