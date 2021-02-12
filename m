From: "Lqp1" <Lqp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Fri, 12 Feb 2021 16:20:38 +0000
Message-ID: <18503.c778292829@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-778292829
X-GitHub-Login: Lqp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm suffering from this bug too; my config is to disable both `keyboard-interactive` and `passwordAuthentication` globally, but setup passwordAuthentication for a particular group (along with other settings) using `Match group [....]`.

One of the workaround would be to use `UsePAM no` globally (I personally don't rely on it), which is not possible currently, as it's hardcoded. Wdyt about having an option in sshd nixpkg to allow to disable this? Adding `UsePAM no` using extraConfig does not work as only first element on config file is taken into account apparently.

EDIT: just saw why it's hardcoded... https://github.com/NixOS/nixpkgs/commit/ae74b0ae587df0750843da2d7cfc6e1e24e63bf2 so best bet is to change PAM config then
