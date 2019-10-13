From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: fix postgresql/redis test
Date: Sun, 13 Oct 2019 11:49:57 +0000
Message-ID: <68441.c541411778@nixpkgs.nixlore.dev>
In-Reply-To: <68441@nixpkgs.nixlore.dev>
References: <68441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68441#issuecomment-541411778
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be some breakage with connecting to postgresql during the installation:

```
nextcloud# [   13.133268] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]: 2019-10-13 11:44:25.831 GMT [800] FATAL:  password authentication failed for user "nextcloud"
nextcloud# [   13.135977] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]: 2019-10-13 11:44:25.831 GMT [800] DETAIL:  User "nextcloud" has no password assigned.
nextcloud# [   13.138797] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]:   Connection matched pg_hba.conf line 4: "host  all all ::1/128      md5"
nextcloud# [   13.152370] Nextcloud[796]: {"reqId":"TxG4oADpWtmci6Q9AKaR","level":2,"time":"2019-10-13T11:44:25+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Error occurred while checking PostgreSQL version, assuming >= 9","userAgent":"--","version":""}
nextcloud# [   13.159860] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]: 2019-10-13 11:44:25.850 GMT [801] FATAL:  password authentication failed for user "nextcloud"
nextcloud# [   13.163490] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]: 2019-10-13 11:44:25.850 GMT [801] DETAIL:  User "nextcloud" has no password assigned.
nextcloud# [   13.166003] c2r8xhhiw77ijzq2b6l6nbpfaq17lfq6-unit-script-postgresql-start[657]:   Connection matched pg_hba.conf line 4: "host  all all ::1/128      md5"
nextcloud: running command: systemctl --no-pager show "multi-user.target"
```

This is broken already without redis.

After the installation fails, we still seem to try to run the `occ` commands, even though the installation fails.


@Ma27, @Ekleog, could you take a look at this?
