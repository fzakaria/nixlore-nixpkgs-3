From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman doesn't work well
Date: Sun, 21 Jul 2019 11:50:36 +0000
Message-ID: <65202.c513546910@nixpkgs.nixlore.dev>
In-Reply-To: <65202@nixpkgs.nixlore.dev>
References: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202#issuecomment-513546910
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `etc."containers/registries.conf"` and `etc."containers/policy.json"`

But i still have the problem

```bash
sudo podman info
[sudo] Mot de passe de pinage404 :
could not get runtime: could not find a working binary (configured options: [/usr/bin/runc /usr/sbin/runc /usr/local/bin/runc /usr/local/sbin/runc /sbin/runc /bin/runc /usr/lib/cri-o-runc/sbin/runc]): invalid argument
```

It seems normal that podman can't find thoses paths under NixOS

But i don't know how you can run it without any other configuration

---

I found this in `man 'libpod.conf'`

```
 runtime_path=""
         Paths to search for a valid OCI runtime binary
```

But i don't know how to get the nix store path of `runc`
