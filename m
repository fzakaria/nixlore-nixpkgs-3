From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Mon, 21 Jan 2019 10:48:05 +0000
Message-ID: <15653.c456030379@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-456030379
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept randomly running into this error:
```
systemctl status user@1000.service
● user@1000.service - User Manager for UID 1000
   Loaded: loaded (/nix/store/kinpd6wss80pf2d04jnvvmw25lzkrlbq-systemd-239/example/systemd/system/user@.service; static; vendor preset: enabled)
  Drop-In: /nix/store/4q9hrmcg2l83cvypzdi2mrbh69zm9nss-system-units/user@.service.d
           └─overrides.conf
   Active: failed (Result: protocol) since Mon 2019-01-21 09:21:36 GMT; 1h 17min ago
  Process: 1243 ExecStart=/nix/store/kinpd6wss80pf2d04jnvvmw25lzkrlbq-systemd-239/lib/systemd/systemd --user (code=exited, status=1/FAILURE)
 Main PID: 1243 (code=exited, status=1/FAILURE)

Jan 21 09:21:36 nixos systemd[1]: Starting User Manager for UID 1000...
Jan 21 09:21:36 nixos systemd[1243]: pam_unix(systemd-user:session): session opened for user chris by (uid=0)
Jan 21 09:21:36 nixos systemd[1243]: Failed to fully start up daemon: Permission denied
Jan 21 09:21:36 nixos systemd[1]: user@1000.service: Failed with result 'protocol'.
Jan 21 09:21:36 nixos systemd[1]: Failed to start User Manager for UID 1000.
```
journalctl -u user@1000.service:
```
Jan 21 09:21:36 nixos systemd[1]: Starting User Manager for UID 1000...
Jan 21 09:21:36 nixos systemd[1243]: pam_unix(systemd-user:session): session opened for user chris by (uid=0)
Jan 21 09:21:36 nixos systemd[1243]: Failed to fully start up daemon: Permission denied
Jan 21 09:21:36 nixos systemd[1]: user@1000.service: Failed with result 'protocol'.
Jan 21 09:21:36 nixos systemd[1]: Failed to start User Manager for UID 1000.
```

When it does happen, just restarting the unit seems to work:
```
systemctl restart user@1000.service
````
