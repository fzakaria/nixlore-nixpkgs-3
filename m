From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Sun, 16 Oct 2016 15:23:50 +0000
Message-ID: <15653.c254053259@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-254053259
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, setting `XDG_RUNTIME_DIR` solves the problem:

```
$ systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
```

but the following works:

```
$ XDG_RUNTIME_DIR="/run/user/$UID" systemctl --user
```
