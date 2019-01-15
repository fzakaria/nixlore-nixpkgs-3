From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Tue, 15 Jan 2019 11:48:01 +0000
Message-ID: <15653.c454365444@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-454365444
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue by accidentally removing all my permissions on my root drive (`/`), and then restoring them. 


Setting `XDG_RUNTIME_DIR` does not seem to make a difference.
```
export XDG_RUNTIME_DIR=/run/user/$(id -u); systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
```
