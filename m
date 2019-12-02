From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Mon, 02 Dec 2019 20:49:50 +0000
Message-ID: <74849.c560574722@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-560574722
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from this error output:
```
machine # [   19.150491] rfjnab4ywjlc4qd507xq8dky534bxidn-unit-script-gitea-pre-start[925]: /nix/store/rfjnab4ywjlc4qd507xq8dky534bxidn-unit-script-gitea-pre-start: line 22:   935 Bad system call         (core dumped) sed -e "s,#secretkey#,$KEY,g" -e "s,#dbpass#,$DBPASS,g" -e "s,#jwtsecet#,$JWTSECET,g" -e "s,#mailerpass#,$MAILERPASSWORD,g" -i /var/lib/gitea/custom/conf/app.ini
```
it looks like it fails in prescript during `sed` in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitea.nix#L365

Interestingly enough, there is a `chmod` right underneath that, in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitea.nix#L370 which does not seem to be the issue.

This does not look like an issue with Gitea itself, since it fails during the service pre script.

Since the `sed` and `chmod` will only be run if the configuration is managed by nix, the tests pass if I set `services.gitea.useWizard = true;` in the test config.

(unfortunatly I don't know much about systemd services and especially systemd sanboxing, so I'm not sure if the information from above is useful or not)
