From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Thu, 08 Nov 2018 18:51:58 +0000
Message-ID: <49385.c437113767@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#issuecomment-437113767
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin can you verify this works, and we probably can strip
```
        # The gitlab:shell:setup regenerates the authorized_keys file so that
        # the store path to the gitlab-shell in it gets updated
        ${pkgs.sudo}/bin/sudo -u ${cfg.user} -H force=yes ${gitlab-rake}/bin/gitlab-rake gitlab:shell:setup
```

from `nixos/modules/services/misc/gitlab.nix` too?
