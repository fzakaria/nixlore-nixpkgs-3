From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nginx configuration test fails during nixos-rebuild switch when you have an existing virtualhost and add a new one
Date: Wed, 24 Apr 2019 20:24:25 +0000
Message-ID: <60180.c486411382@nixpkgs.nixlore.dev>
In-Reply-To: <60180@nixpkgs.nixlore.dev>
References: <60180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60180#issuecomment-486411382
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reliably reproduce the bug now. 

First deploy:
```
{ ... }:
{
 services.nginx.virtualHosts."a.example.com" = {
      forceSSL = true;
      enableACME = true;
};
}
```

and after that, deploy:

```
{ ... }:
{
 services.nginx.virtualHosts."a.example.com" = {
      forceSSL = true;
      enableACME = true;
};
 services.nginx.virtualHosts."b.example.com" = {
      forceSSL = true;
      enableACME = true;
};
}
```
Nginx should fail to start now.

If you manually `sudo systemctl restart nginx` a few seconds later, everything works. So
it seems like some kind of race coniditon

 However, im not sure how to make a regression 
test for bugs in switching configurations.  https://github.com/NixOS/nixpkgs/issues/20886 seems relevant for that.

I noticed actually another bug here. if a `preStart` script failed for a systemd unit, `nixos-rebuild switch` 
doesn't call `systemctl status` in the failed unit.   So `nginx.service` status is not shown eventhough it failed, whilst the subsequent `acme-*` service that failed (because `nginx` is down) did show its status

```
[arian@t430s:~/Projects/nixos-stuff]$ ./deploy.sh arianvp.me root@arianvp.me switch
Building closure
Built /nix/store/qz9bbiz8yfqkka4jxx62f48pimzf3sln-nixos-system-unnamed-19.03pre-git
Copying closure
C_GetAttributeValue failed: 18
Enter PIN for 'YubiKey PIV': 
Setting profile
Switching to configuration
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles
restarting the following units: nginx.service
Job for nginx.service failed because the control process exited with error code.
See "systemctl status nginx.service" and "journalctl -xe" for details.
the following new units were started: acme-techstock.photos.timer
warning: the following units failed: acme-techstock.photos.service

● acme-techstock.photos.service - Renew ACME Certificate for techstock.photos
   Loaded: loaded (/nix/store/v1gbcjamgdskip29anw979kd7xqbjjv1-unit-acme-techstock.photos.service/acme-techstock.photos.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2019-04-24 20:12:35 UTC; 1s ago
  Process: 20689 ExecStopPost=/nix/store/nqr5924pcspanpzfpy284c6wmkbvwf9c-unit-script-acme-techstock.photos-post-stop (code=exited, status=0/SUCCESS)
  Process: 20657 ExecStart=/nix/store/wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start (code=exited, status=2)
  Process: 20637 ExecStartPre=/nix/store/d2hww5ld6fsplrwzm618g6q3wpx212cn-unit-script-acme-techstock.photos-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 20657 (code=exited, status=2)

Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]:   File "/nix/store/sdxdf6j87iwzlz4r5d5bphka0937wlxh-simp_le-client-0.9.0/lib/python3.7/site-packages/simp_le.py", line 563, in save
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]:     pems = [self.dump_cert(data.cert)]
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]:   File "/nix/store/sdxdf6j87iwzlz4r5d5bphka0937wlxh-simp_le-client-0.9.0/lib/python3.7/site-packages/simp_le.py", line 449, in dump_cert
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]:     return OpenSSL.crypto.dump_certificate(self.typ, data.wrapped).strip()
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]: AttributeError: 'NoneType' object has no attribute 'wrapped'
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]: Unhandled error has happened, traceback is above
Apr 24 20:12:35 arianvp.me wms6xpqb88axk26y9l6q9jj0iqzkv5i8-unit-script-acme-techstock.photos-start[20657]: Debugging tips: -v improves output verbosity. Help is available under --help.
Apr 24 20:12:35 arianvp.me systemd[1]: acme-techstock.photos.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Apr 24 20:12:35 arianvp.me systemd[1]: acme-techstock.photos.service: Failed with result 'exit-code'.
Apr 24 20:12:35 arianvp.me systemd[1]: Failed to start Renew ACME Certificate for techstock.photos.
```
