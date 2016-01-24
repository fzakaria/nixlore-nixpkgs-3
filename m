From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN service doesn't fail if there are startup errors
Date: Sun, 24 Jan 2016 22:37:36 +0000
Message-ID: <9774.c174348647@nixpkgs.nixlore.dev>
In-Reply-To: <9774@nixpkgs.nixlore.dev>
References: <9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9774#issuecomment-174348647
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@NdNdNx:~]$ systemctl status openvpn-....service
● openvpn-....service - OpenVPN instance ‘...’
   Loaded: loaded (/nix/store/v60vpinii3vy17xad6bh4nivl3h1jny4-unit-openvpn-....service/openvpn-....service)
   Active: failed (Result: start-limit) since Sun 2016-01-24 16:15:43 CST; 5s ago
  Process: 19323 ExecStart=openvpn --config /nix/store/anlszqd9dbg5f1wny3xkjbv2bgskmn4s-openvpn-config-... (code=exited, status=1/FAILURE)
 Main PID: 19323 (code=exited, status=1/FAILURE)
```

```
Jan 24 16:17:57 NdNdNx systemd[1]: Starting OpenVPN instance ‘...’...
Jan 24 16:17:57 NdNdNx openvpn[19344]: Options error: Unrecognized option or missing parameter(s) in /nix/store/anlszqd9dbg5f1
Jan 24 16:17:57 NdNdNx openvpn[19344]: Use --help for more information.
Jan 24 16:17:57 NdNdNx systemd[1]: openvpn-....service: main process exited, code=exited, status=1/FAILURE
Jan 24 16:17:57 NdNdNx systemd[1]: Failed to start OpenVPN instance ‘...’.
Jan 24 16:17:57 NdNdNx systemd[1]: Unit openvpn-....service entered failed state.
Jan 24 16:17:57 NdNdNx systemd[1]: openvpn-....service failed.
Jan 24 16:17:57 NdNdNx systemd[1]: openvpn-....service holdoff time over, scheduling restart.
```
