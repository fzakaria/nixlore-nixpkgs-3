From: "hugbubby" <hugbubby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Mon, 11 May 2020 04:09:51 +0000
Message-ID: <23363.c626458636@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-626458636
X-GitHub-Login: hugbubby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't be fixed in 17.03 but is fixed in master.

This is exact problem is happening right now for me:

```
May 10 19:47:13 lcnix systemd[1265]: Started Redshift colour temperature adjuster.
May 10 19:47:13 lcnix redshift[8433]: `RANDR Query Version' returned error -1
May 10 19:47:13 lcnix redshift[8433]: Initialization of randr failed.
May 10 19:47:13 lcnix redshift[8433]: Trying next method...
May 10 19:47:13 lcnix redshift[8433]: X request failed: XOpenDisplay
May 10 19:47:13 lcnix redshift[8433]: Initialization of vidmode failed.
May 10 19:47:13 lcnix redshift[8433]: Trying next method...
May 10 19:47:13 lcnix redshift[8433]: No more methods to try.
May 10 19:47:13 lcnix systemd[1265]: redshift.service: Main process exited, code=exited, status=1/FAILURE
May 10 19:47:13 lcnix systemd[1265]: redshift.service: Failed with result 'exit-code'.

```
