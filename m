From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Sat, 16 Mar 2019 16:04:30 +0000
Message-ID: <56423.rc266206151@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc263996291@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc263996291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r266206151
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/unit-rootless.patch b/pkgs/servers/http/unit/unit-rootless.patch
> @@ -0,0 +1,24 @@
> [...]
> +--- a/src/nxt_process.c
> ++++ b/src/nxt_process.c
> +@@ -136,7 +136,7 @@ nxt_process_start(nxt_task_t *task, nxt_process_t *process)
> +
> +     nxt_random_init(&thread->random);
> +
> +-    if (init->user_cred != NULL && getuid() == 0) {
> ++    if (init->user_cred != NULL) {

```
● unit.service - Unit App Server
   Loaded: loaded (/nix/store/997ams0c3w3r0x8v1mgsmrakq7ai6w9q-unit-unit.service/unit.service; enabled; vendor preset: enabled)
   Active: active (running) since Fri 2019-03-15 22:26:42 MSK; 20h ago
 Main PID: 7854 (unitd)
    Tasks: 12 (limit: 1172)
   Memory: 114.3M
   CGroup: /system.slice/unit.service
           ├─7854 unit: main v1.8.0 [/nix/store/c7469fsxzhwzjh0khkamrx3zbcx2dzn5-unit-1.8.0/bin/unitd --control unix:/run/unit/control.unit.sock --pid /run/unit/unit.pid --log /var/log/unit/unit.log --state /var/spool/unit --no-daemon --user unit --group unit]
           ├─7879 unit: controller
           ├─7880 unit: router
           ├─7882 unit: "php-72-roundcube" application
           ├─7898 unit: "php-72-roundcube" application
           ├─7903 unit: "php-72-roundcube" application
           ├─7904 unit: "php-72-roundcube" application
           ├─7907 unit: "php-72-info" application
           ├─7918 unit: "php-72-bench" application
           └─7928 unit: "php-72-prober" application

мар 15 22:26:41 web.elven.pw systemd[1]: Starting Unit App Server...
мар 15 22:26:41 web.elven.pw unitd[7854]: 2019/03/15 22:26:41 [info] 7854#7854 unit started
мар 15 22:26:41 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]:   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
мар 15 22:26:41 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]:                                  Dload  Upload   Total   Spent    Left  Speed
мар 15 22:26:42 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]: [237B blob data]
мар 15 22:26:42 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]: {
мар 15 22:26:42 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]:         "success": "Reconfiguration done."
мар 15 22:26:42 web.elven.pw niavz4asw6q16r82kg115ak05hpw6ak6-unit-script-unit-post-start[7855]: }
мар 15 22:26:42 web.elven.pw systemd[1]: Started Unit App Server.

```
