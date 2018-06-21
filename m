From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 21 Jun 2018 09:20:18 +0000
Message-ID: <41723.c399035219@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399035219
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix why-depends -f . udisks python2
/nix/store/zgbhf3yx7sbzp4x4v1j0i3ypyg2szjsp-udisks-2.7.6
╚═══libexec/udisks2/udisksd: …-systemd-238-lib/lib:/nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17/lib:/nix/store…
    => /nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17
    ╚═══lib/libbd_crypto.so.2.0.0: …-systemd-238-lib/lib:/nix/store/qy51j48qw21693ij1h6yi19fwi3f6nmy-volume_key-0.3.10/lib:/nix/stor…
        => /nix/store/qy51j48qw21693ij1h6yi19fwi3f6nmy-volume_key-0.3.10
        ╚═══lib/python2.7/site-packages/_volume_key.la: …masb-pcre-8.41/lib -L/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/lib -lpython2.7 /…
            => /nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15
$ nix why-depends -f . udisks gtk2
/nix/store/zgbhf3yx7sbzp4x4v1j0i3ypyg2szjsp-udisks-2.7.6
╚═══libexec/udisks2/udisksd: …-systemd-238-lib/lib:/nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17/lib:/nix/store…
    => /nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17
    ╚═══lib/libbd_crypto.so.2.0.0: …-systemd-238-lib/lib:/nix/store/qy51j48qw21693ij1h6yi19fwi3f6nmy-volume_key-0.3.10/lib:/nix/stor…
        => /nix/store/qy51j48qw21693ij1h6yi19fwi3f6nmy-volume_key-0.3.10
        ╚═══bin/volume_key: …-util-linux-2.32/lib:/nix/store/0yjdzvzgzq19rdcwjmxgn3jpjxczap9w-gpgme-1.11.1/lib:/nix/store/ail…
            => /nix/store/0yjdzvzgzq19rdcwjmxgn3jpjxczap9w-gpgme-1.11.1
            ╚═══lib/libgpgme.so.11.20.1: …=%a..release_op_data./nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/bin.....gpgme-walk_…
                => /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8
                ╚═══bin/dirmngr: ….2.8/var/cache/gnupg./nix/store/21wwwsgs87r5pwci91ns0d6zk189j7kv-pinentry-1.1.0/bin/pinentry.~/.…
                    => /nix/store/21wwwsgs87r5pwci91ns0d6zk189j7kv-pinentry-1.1.0
                    ╚═══bin/pinentry-gtk-2: …ibgpg-error-1.28/lib:/nix/store/53ypvbni29lmbyar22rkl94503b98ffm-gtk+-2.24.32/lib:/nix/store/gcj…
                        => /nix/store/53ypvbni29lmbyar22rkl94503b98ffm-gtk+-2.24.32
$ nix why-depends -f . udisks systemd
/nix/store/zgbhf3yx7sbzp4x4v1j0i3ypyg2szjsp-udisks-2.7.6
╚═══libexec/udisks2/udisksd: …-systemd-238-lib/lib:/nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17/lib:/nix/store…
    => /nix/store/84gh7y8nlvwi45nigd95hskll5yf20wf-libblockdev-2.17
    ╚═══lib/libbd_crypto.la: …b/libcryptsetup.la -L/nix/store/k61hikmpns09p8csddc1q2g7sbplwba5-lvm2-2.02.177/lib -L/nix/store/…
        => /nix/store/k61hikmpns09p8csddc1q2g7sbplwba5-lvm2-2.02.177
        ╚═══lib/systemd/system-generators/lvm2_activation_generator_systemd_red_hat: …ervice].ExecStartPre=/nix/store/5pi082mkn91pmwrbhfn7hwg52vcppj5s-systemd-238/bin/udevadm settle.…
            => /nix/store/5pi082mkn91pmwrbhfn7hwg52vcppj5s-systemd-238
```

* `python2` dependency via `volume_key` can be fixed by moving python bindings to a separate output.
* `gtk2` is pulled in by `pinentry`, @fpletz was working on making the frontend configurable by NixOS module, IIRC, which might fix this.
* `systemd` we will probably unable to get rid of.
