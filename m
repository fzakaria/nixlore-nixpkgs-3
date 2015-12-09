From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Wed, 09 Dec 2015 14:02:23 +0000
Message-ID: <11467.c163246042@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-163246042
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only relevant line is:

```
display-manager-start[1569]: ** (lightdm:1569): CRITICAL **: session_get_login1_session_id: assertion 'session != NULL' failed
```

Then the service just fails and restarts. In `/var/log` only this seems relevant:

```
systemd-logind: failed to get session: PID 1624 does not belong to any known session
```
