From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.nextcloud.config.adminpassFile doesn't accept space-separated passwords
Date: Mon, 31 Aug 2020 19:37:12 +0000
Message-ID: <49487.c683991064@nixpkgs.nixlore.dev>
In-Reply-To: <49487@nixpkgs.nixlore.dev>
References: <49487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49487#issuecomment-683991064
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who, I was not expecting that, but that issue completely broke my install with a strange error message:

```
[root@colisson:/etc/nixos]# rm -rf /var/lib/nextcloud/

[root@me:/etc/nixos]# nixos-rebuild --switch
Nixpkgs: /nix/store/m59d3v89nhp9207hgvf6v21wxq7lhq64-source
building Nix...
building the system configuration...
trace: warning: builtPerlPackage: `name' ("shelldap-1.4.0") is deprecated, use `pname' and `version' instead
trace: warning: builtPerlPackage: `name' ("Term-Shell-0.10") is deprecated, use `pname' and `version' instead
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles
warning: the following units failed: nextcloud-setup.service

● nextcloud-setup.service
   Loaded: loaded (/nix/store/q9r1sxxbcn1dym25npffg9zkcj36v2wv-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2020-08-31 21:17:09 CEST; 159ms ago
  Process: 30700 ExecStart=/nix/store/vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start (code=exited, status=1/FAILURE)
 Main PID: 30700 (code=exited, status=1/FAILURE)
       IP: 0B in, 0B out
      CPU: 1.487s

Aug 31 21:17:05 colisson sudo[30708]: pam_unix(sudo:session): session opened for user nextcloud by (uid=0)
Aug 31 21:17:09 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[30700]:
Aug 31 21:17:09 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[30700]:   Too many arguments, expected arguments "command".
Aug 31 21:17:09 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[30700]:
Aug 31 21:17:09 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[30700]: maintenance:install [--database DATABASE] [--database-name DATABASE-NAME] [--database-host DATABASE-HOST] [--database-port DATABASE-PORT] [--database-user DATABASE-USER] [--database-pass [DATABASE-PASS]] [--database-table-prefix [DATABASE-TABLE-PREFIX]] [--database-table-space [DATABASE-TABLE-SPACE]] [--admin-user ADMIN-USER] [--admin-pass ADMIN-PASS] [--admin-email [ADMIN-EMAIL]] [--data-dir DATA-DIR]...
Aug 31 21:17:09 colisson sudo[30708]: pam_unix(sudo:session): session closed for user nextcloud
Aug 31 21:17:09 colisson systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 31 21:17:09 colisson systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 31 21:17:09 colisson systemd[1]: Failed to start nextcloud-setup.service.
Aug 31 21:17:09 colisson systemd[1]: nextcloud-setup.service: Consumed 1.487s CPU time, no IP traffic.
Hint: Some lines were ellipsized, use -l to show in full.
warning: error(s) occurred while switching to the new configuration


[root@me:/etc/nixos]# nixos-rebuild --switch
Nixpkgs: /nix/store/m59d3v89nhp9207hgvf6v21wxq7lhq64-source
building Nix...
building the system configuration...
trace: warning: builtPerlPackage: `name' ("shelldap-1.4.0") is deprecated, use `pname' and `version' instead
trace: warning: builtPerlPackage: `name' ("Term-Shell-0.10") is deprecated, use `pname' and `version' instead
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles
warning: the following units failed: nextcloud-setup.service

● nextcloud-setup.service

   Loaded: loaded (/nix/store/q9r1sxxbcn1dym25npffg9zkcj36v2wv-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2020-08-31 21:20:44 CEST; 144ms ago
  Process: 31420 ExecStart=/nix/store/vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start (code=exited, status=1/FAILURE)
 Main PID: 31420 (code=exited, status=1/FAILURE)
       IP: 0B in, 0B out
      CPU: 1.537s

Aug 31 21:20:39 colisson sudo[31427]: pam_unix(sudo:session): session opened for user nextcloud by (uid=0)
Aug 31 21:20:44 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[31420]: Nextcloud is not installed - only a limited number of commands are available
Aug 31 21:20:44 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[31420]:
Aug 31 21:20:44 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[31420]:   Command "upgrade" is not defined.
Aug 31 21:20:44 colisson vzi7spighcmjcvv712023igp0hq996bx-unit-script-nextcloud-setup-start[31420]:
Aug 31 21:20:44 colisson sudo[31427]: pam_unix(sudo:session): session closed for user nextcloud
Aug 31 21:20:44 colisson systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 31 21:20:44 colisson systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 31 21:20:44 colisson systemd[1]: Failed to start nextcloud-setup.service.
Aug 31 21:20:44 colisson systemd[1]: nextcloud-setup.service: Consumed 1.537s CPU time, no IP traffic.
warning: error(s) occurred while switching to the new configuration
```

removing spaces in the password removes also the error message!
