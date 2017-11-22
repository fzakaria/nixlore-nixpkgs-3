From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Wed, 22 Nov 2017 10:36:41 +0000
Message-ID: <30330.c346311040@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#issuecomment-346311040
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HM was in https://github.com/rycee/home-manager/commit/bf3a8c63838c998e06e6825ac80f1a9a7f735a57 changed to only use `HOME_MANAGER_PATH`. I.e. the substitutions `MODULES_PATH` and `HOME_MANAGER_EXPR_PATH` were removed. So to fix your issue I believe you can change the line

    --subst-var-by HOME_MANAGER_PATH '${confPath}'

to read

    --subst-var-by HOME_MANAGER_PATH '${src}'

This change was made to support the new [installation instructions](https://github.com/rycee/home-manager#installation) and also using Home Manager as a [NixOS module](https://github.com/rycee/home-manager/tree/nixos-module).

My suggestion is still to install HM separately from Nixpkgs for now and use the `programs.home-manager.enable` option to automatically keep it up-to-date.
