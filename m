From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting nginx hangs forever
Date: Fri, 29 Dec 2017 16:07:05 +0000
Message-ID: <33172.c354464763@nixpkgs.nixlore.dev>
In-Reply-To: <33172@nixpkgs.nixlore.dev>
References: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172#issuecomment-354464763
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On similar machines deployed the same way, but that are not in the middle of a `nixops deploy` right now, `systemctl restart nginx.service` succeeds immediately with:

```
Dec 29 16:02:19 node-3 systemd[1]: Stopping Nginx Web Server...
Dec 29 16:02:19 node-3 systemd[1]: Stopped Nginx Web Server.
Dec 29 16:02:19 node-3 systemd[1]: Starting Nginx Web Server...
Dec 29 16:02:19 node-3 nginx-pre-start[1217]: nginx: the configuration file /nix/store/qlcqn1k6ra0i6azp6n0gb4a2ldckqciz-nginx.conf syntax is ok
Dec 29 16:02:19 node-3 nginx-pre-start[1217]: nginx: configuration file /nix/store/qlcqn1k6ra0i6azp6n0gb4a2ldckqciz-nginx.conf test is successful
Dec 29 16:02:19 node-3 systemd[1]: Started Nginx Web Server.
```
