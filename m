From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Fri, 19 Mar 2021 23:12:45 +0000
Message-ID: <2878.c803184524@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-803184524
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue here is that activate fails and that means no systemd in the path so `exec` at the end of `/init` doesn't do anything. The following ~works but of course it'd be better to figure out why activate fails.
```
  container2 = (import <nixpkgs/nixos/lib/eval-config.nix> {
    inherit system;
    modules = [{
      nixpkgs.system = system;
      boot.isContainer = true;
      networking.firewall.enable = false;
      security.audit.enable = false;
      services.postgresql.enable = true;
      environment.systemPackages = [ systemd ];
    }];
  }).config.system.build.toplevel;
```
```
<<< NixOS Stage 2 >>>

rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/..data': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/token': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/namespace': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/ca.crt': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/..2021_03_19_23_08_27.915364990/token': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/..2021_03_19_23_08_27.915364990/namespace': Read-only file system
rm: cannot remove '/var/run/secrets/kubernetes.io/serviceaccount/..2021_03_19_23_08_27.915364990/ca.crt': Read-only file system
running activation script...
setting up /etc...
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 120.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 120.
starting systemd...

Welcome to NixOS 20.09 (Nightingale)!

[  OK  ] Created slice system-getty.slice.
[  OK  ] Created slice system-serial\x2dgetty.slice.
[  OK  ] Created slice User and Session Slice.
[  OK  ] Started Dispatch Password …ts to Console Directory Watch.
[  OK  ] Started Forward Password R…uests to Wall Directory Watch.
[UNSUPP] Starting of /dev/ttyS0 not supported.
[DEPEND] Dependency failed for Serial Getty on ttyS0.
[  OK  ] Reached target Containers.
[  OK  ] Reached target Paths.
[  OK  ] Reached target Remote File Systems.
[  OK  ] Reached target Slices.
[  OK  ] Reached target Swap.
[  OK  ] Listening on Process Core Dump Socket.
[  OK  ] Listening on initctl Compatibility Named Pipe.
[  OK  ] Listening on Journal Audit Socket.
[  OK  ] Listening on Journal Socket (/dev/log).
[  OK  ] Listening on Journal Socket.
...

[FAILED] Failed to start DHCP Client.
See 'systemctl status dhcpcd.service' for details.
[  OK  ] Reached target Network is Online.
[  OK  ] Reached target Multi-User System.
```
