From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sat, 04 Apr 2020 05:48:55 +0000
Message-ID: <56255.c608979123@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-608979123
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having an issue very similar to this, but with `services.ngnix.user` set to the default. The issue is that the `nginx` user cannot write to `client_body_temp` or `proxy_temp` (or any of the other directories with group of `nobody`. This causes issues for Airsonic (when I download files) and Marix (when I send messages) because Nginx aggressively buffers large downloads and uploads using files in `client_body_temp` and `proxy_temp`.

My workaround for now has been to just SSH to my server and `chown -R nginx:nginx /var/spool/nginx`, but this is not sustainable. Should the Nginx module also have rules for:

```
      "d '${cfg.stateDir}/client_body_temp' 0750 ${cfg.user} ${cfg.group} - -"
      "d '${cfg.stateDir}/fastcgi_temp' 0750 ${cfg.user} ${cfg.group} - -"
      "d '${cfg.stateDir}/proxy_temp' 0750 ${cfg.user} ${cfg.group} - -"
      "d '${cfg.stateDir}/scgi_temp' 0750 ${cfg.user} ${cfg.group} - -"
      "d '${cfg.stateDir}/uwsgi_temp' 0750 ${cfg.user} ${cfg.group} - -"
```
(which are the directories that nginx appears to create) in addition to the already existing:
```
      "d '${cfg.stateDir}/logs' 0750 ${cfg.user} ${cfg.group} - -"
```
?

I'm very new to this whole NixOS thing, so maybe there's a better way of achieving what I'm trying to accomplish.
