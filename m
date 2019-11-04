From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase fails to start
Date: Mon, 04 Nov 2019 12:24:21 +0000
Message-ID: <72324.c549330700@nixpkgs.nixlore.dev>
In-Reply-To: <72324@nixpkgs.nixlore.dev>
References: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324#issuecomment-549330700
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange - here I have this:

```sh
$ systemctl --user status keybase
● keybase.service - Keybase service
   Loaded: loaded (/nix/store/0qc32vgnad8grmkh5z0b1mhla6wli3gv-unit-keybase.service/keybase.service; enabled; vendor preset: enabled)
   Active: active (running) since Mon 2019-11-04 19:58:04 +08; 24min ago
 Main PID: 1142 (keybase)
    Tasks: 14
   Memory: 178.6M
      CPU: 6.416s
   CGroup: /user.slice/user-1000.slice/user@1000.service/keybase.slice/keybase.service
           └─1142 /nix/store/7hfqb3s2fi8xz3qhkdjmfnghdv0jw3h5-keybase-4.6.0-bin/bin/keybase service --auto-forked
```

and then:
```sh
$ groups
users wheel cdrom dialout libvirtd vboxusers wireshark
```

There must be some other groups that's messing with things. @domenkozar, what does ```groups``` show on your side?
