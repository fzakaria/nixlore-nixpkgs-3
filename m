From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol-qt: use libsForQt5.callPackage
Date: Mon, 30 Oct 2017 23:51:38 +0000
Message-ID: <31009.r73022033@nixpkgs.nixlore.dev>
In-Reply-To: <31009@nixpkgs.nixlore.dev>
References: <31009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31009#pullrequestreview-73022033
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

AFAIK this is a correct change, but it would not have prevented you from having the issue you describe: `qt5.callPackage` will ensure that your package does not depend on Qt 5.6 and Qt 5.9 simultaneously, but it will not help you when you install something that depends on Qt 5.9.1 with `nix-env`, update the channel which is now on Qt 5.9.2, and perform `nix-env -i pavucontrol-qt`.

Reviewed-by: orivej <orivej@users.noreply.github.com>
