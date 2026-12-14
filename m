From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/ttys/getty: console-getty.service fails to start in an Incus container by default
Date: Mon, 14 Dec 2026 16:32:02 +0000
Message-ID: <590710.c7706196618@nixpkgs.nixlore.dev>
In-Reply-To: <590710@nixpkgs.nixlore.dev>
References: <590710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590710#issuecomment-7706196618
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream Incus is https://github.com/lxc/incus/pull/2554#issuecomment-3395197681 in their images, so a workaround exists in some shape or form.

Yes, and we consume the lxc generator in our modules. https://github.com/NixOS/nixpkgs/blob/2faf7ab9f3737f0022d17d2955addc4faba967d5/nixos/modules/virtualisation/lxc-container.nix#L137
```
𑁱 tail /nix/store/zjalx5lc8pxc1hixv12vxs13hhr6k9n9-distrobuilder-nixos-generator/lib/systemd/system-generators/.lxc-wrapped
if [ "${SYSTEMD}" -ge 258 ]; then
        mkdir -p "/run/systemd/system/console-getty.service.d/"
        cat <<-EOF > /run/systemd/system/console-getty.service.d/override.conf
                [Service]
                ExecStart=
                ExecStart=-/run/current-system/sw/bin/agetty -o '-- \\\\u' --noreset --noclear --keep-baud 115200,57600,38400,9600 console
                StandardInput=null
                StandardOutput=null
                EOF
fi
```
So this should be overridden at runtime.

Is it possible you're not including lxc-container.nix in your config? If you are, I may need a reproducer config.
