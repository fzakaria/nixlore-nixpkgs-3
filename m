From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ClamAV/clamscan doesn't work
Date: Fri, 13 Jan 2017 14:59:38 +0000
Message-ID: <21006.c272462924@nixpkgs.nixlore.dev>
In-Reply-To: <21006@nixpkgs.nixlore.dev>
References: <21006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21006#issuecomment-272462924
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@nixos:~]# grep 'ExecStart=' /etc/systemd/system/clamd.service
ExecStart=/nix/store/6mm25gb09f3k728xg7kh9nsw3afp48ds-clamav-0.99.2/bin/clamd --config-file=/nix/store/sf94qc819rdivmaa57am3r9nrc1kwl60-clamd.conf
```
This takes the `clamd` from the `bin` directory, but it doesn't seem to exist:
```
[root@nixos:~]# /nix/store/6mm25gb09f3k728xg7kh9nsw3afp48ds-clamav-0.99.2/bin/clamd --config-file=/nix/store/sf94qc819rdivmaa57am3r9nrc1kwl60-clamd.conf
-bash: /nix/store/6mm25gb09f3k728xg7kh9nsw3afp48ds-clamav-0.99.2/bin/clamd: No such file or directory
```
But it seams to run when I use `sbin/clamd`:
```
[root@nixos:~]# /nix/store/6mm25gb09f3k728xg7kh9nsw3afp48ds-clamav-0.99.2/sbin/clamd --config-file=/nix/store/sf94qc819rdivmaa57am3r9nrc1kwl60-clamd.conf
<keeps blocking>
```
Is the solution to change the service file or should the clamd executable be moved to  `bin/` (freshclam is also in `bin`)?
