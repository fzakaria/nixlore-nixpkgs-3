From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With mlocate normal users cannot access /var/cache
Date: Wed, 24 May 2017 09:58:34 +0000
Message-ID: <26052.c303676714@nixpkgs.nixlore.dev>
In-Reply-To: <26052@nixpkgs.nixlore.dev>
References: <26052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26052#issuecomment-303676714
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information:

```
# systemctl status update-locatedb
● update-locatedb.service - Update Locate Database
   Loaded: loaded (/nix/store/hvppx691rlm50drqmy3bbxgbihqacd20-unit-update-locatedb.service/update-locatedb.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2017-05-24 06:00:01 BRT; 57min ago
  Process: 13268 ExecStart=/nix/store/mhwn1prj1vbn9lqqq2rxin2b8761y569-unit-script/bin/update-locatedb-start (code=exited, status=1/FAILURE)
 Main PID: 13268 (code=exited, status=1/FAILURE)

May 24 06:00:00 jrm.no-ip.org systemd[1]: Started Update Locate Database.
May 24 06:00:01 jrm.no-ip.org update-locatedb-start[13268]: /nix/store/j96vg63fm5v7kxfg308q99jasx40f05h-mlocate-0.26/bin/updatedb: unrecognized option '--localuser=nobody'
May 24 06:00:01 jrm.no-ip.org systemd[1]: update-locatedb.service: Main process exited, code=exited, status=1/FAILURE
May 24 06:00:01 jrm.no-ip.org systemd[1]: update-locatedb.service: Unit entered failed state.
May 24 06:00:01 jrm.no-ip.org systemd[1]: update-locatedb.service: Failed with result 'exit-code'.
```
