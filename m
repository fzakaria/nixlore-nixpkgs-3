From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-rustdt: init at 0.6.2-master-160728
Date: Thu, 08 Sep 2016 10:53:09 +0000
Message-ID: <18427.c245562307@nixpkgs.nixlore.dev>
In-Reply-To: <18427@nixpkgs.nixlore.dev>
References: <18427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18427#issuecomment-245562307
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny: I don't think it's currently possible to compose eclipse and various plugins with `environment.systemPackages` or `nix-env -i`. But `eclipseWithPlugins` is a really lightweight function, it's just a small wrapper that connects an eclipse package to a set of plugins and startup arguments. So one can easily keep expressions/packages like in this PR directly in `environment.systemPackages` or `~/.nixpkgs/config.nix`. I currently do that.
