From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind update (9.12.4-P1) build failure on aarch64
Date: Sat, 27 Apr 2019 12:18:02 +0000
Message-ID: <60301.c487281401@nixpkgs.nixlore.dev>
In-Reply-To: <60301@nixpkgs.nixlore.dev>
References: <60301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60301#issuecomment-487281401
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like that isn't properly implemented upstream? I am still seeing the same / a similar issue:

```
client.c: In function 'mark_tcp_active':
client.c:431:3: warning: implicit declaration of function 'isc_atomic_xadd'; did you mean 'isc_time_add'? [-Wimplicit-function-declaration]
   isc_atomic_xadd(&client->interface->ntcpactive, 1);
   ^~~~~~~~~~~~~~~
   isc_time_add
```

Was worth a shot...
