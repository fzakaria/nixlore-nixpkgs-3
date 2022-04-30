From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Sat, 30 Apr 2022 09:51:52 +0000
Message-ID: <4002.c1113959941@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-1113959941
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not be possible anymore because switch-to-configuration.pl never stops units ending in `.mount`:
```perl
    } elsif ($unit =~ /\.mount$/msx) {
        # Reload the changed mount unit to force a remount.
        # FIXME: only reload when Options= changed, restart otherwise
        $units_to_reload->{$unit} = 1;
        record_unit($reload_list_file, $unit);
```

I still plan to address that FIXME in the code though, but explicitly exclude `-.mount` and `nix.mount`.
