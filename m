From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modifying a service in systemd.user.services does not cause daemon-reload
Date: Fri, 22 Apr 2016 11:55:24 +0000
Message-ID: <7326.c213393380@nixpkgs.nixlore.dev>
In-Reply-To: <7326@nixpkgs.nixlore.dev>
References: <7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7326#issuecomment-213393380
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just wrote an activation script that does the following for all users that have lingering enabled:

```
${pkgs.systemd}/bin/systemd-run --setenv=XDG_RUNTIME_DIR="/run/user/${toString user.uid}" \
  --uid ${user.name}  ${pkgs.systemd}/bin/systemctl --user daemon-reload
```
