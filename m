From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 09:31:44 +0000
Message-ID: <28729.r59498283@nixpkgs.nixlore.dev>
In-Reply-To: <28729@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#pullrequestreview-59498283
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me.

Even if it's more verbose, the simple approach is probably better because it allows to plug things in different ways. For example we might have a terraform2nix that generates the plugin set and then it will be `terraform.withPlugins (import ./terraform2nix.nix { pkgs })`.

We don't know how the terraform2nix tool will look like yet. It might be necessary to scan all the modules if third-parties start including provider version ranges. For now I'm fine with a script that generates all the terraform plugins from the latest git tags.
