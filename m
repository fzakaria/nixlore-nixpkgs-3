From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:21:03 +0000
Message-ID: <14683.c209967010@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209967010
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I check out master and open `syncthing.nix`, I only see one reference to `environment.systemPackages` on [line 132](/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/syncthing.nix#L132).

Are you testing against nixos-unstable? There is a merge conflict when cherry-picking and the systemPackages line was indeed moved around, so maybe you didn't remove it when handling the conflict?
