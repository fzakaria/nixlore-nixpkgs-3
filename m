From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 20 May 2016 08:27:15 +0000
Message-ID: <9903.c220546072@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-220546072
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've doublechecked that. With ati_unfree I have reddish screen and this in logs

```
May 20 11:09:13 master systemd[5814]: Started Redshift colour temperature adjuster.
May 20 11:09:13 master redshift[5818]: Invalid MIT-MAGIC-COOKIE-1 key`RANDR Query Version' returned error -1
May 20 11:09:13 master redshift[5818]: Initialization of randr failed.
May 20 11:09:13 master redshift[5818]: Trying next method...
May 20 11:09:13 master redshift[5818]: Invalid MIT-MAGIC-COOKIE-1 keyX request failed: XOpenDisplay
May 20 11:09:13 master redshift[5818]: Initialization of vidmode failed.
May 20 11:09:13 master redshift[5818]: Trying next method...
May 20 11:09:13 master redshift[5818]: No more methods to try.
May 20 11:09:13 master systemd[5814]: redshift.service: Main process exited, code=exited, status=1/FAILURE
May 20 11:09:13 master systemd[5814]: redshift.service: Unit entered failed state.
May 20 11:09:13 master systemd[5814]: redshift.service: Failed with result 'exit-code'.
May 20 11:09:16 master systemd[5814]: redshift.service: Service hold-off time over, scheduling restart.
May 20 11:09:16 master systemd[5814]: Stopped Redshift colour temperature adjuster.
May 20 11:09:16 master systemd[5814]: Started Redshift colour temperature adjuster.
May 20 11:09:16 master redshift[5993]: Using method `randr'.
```

and 

```
[danbst@master:~]$ ps aux | grep redshift
danbst    5993  0.0  0.1 159824  3528 ?        Ss   11:09   0:00 /nix/store/4xv2jxlh806qvmxmd23pk75dva0mhpk9-redshift-1.11/bin/redshift -l 50.0 31.0 -t 5500 3700 -b 1 1
danbst    6265  0.0  0.0 117048  2236 pts/0    S+   11:16   0:00 grep redshift
```

and

```
[danbst@master:~]$ sudo systemctl status redshift
● redshift.service
   Loaded: not-found (Reason: No such file or directory)
   Active: inactive (dead)
```

With default drivers I have same in logs, but screen is whiteish.
My APU is AMD A8-7600 Radeon R7
