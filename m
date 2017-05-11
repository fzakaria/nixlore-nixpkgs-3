From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.14 -> 2.0.15
Date: Thu, 11 May 2017 05:32:42 +0000
Message-ID: <25690.c300686743@nixpkgs.nixlore.dev>
In-Reply-To: <25690@nixpkgs.nixlore.dev>
References: <25690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25690#issuecomment-300686743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried:

```
{ # /etc/nixos/configuration.nix
  services.uwsgi.enable = true;
}
```

but it failed to start:

```
$ systemctl status uwsgi
● uwsgi.service
   Loaded: loaded (/nix/store/xg4asbs7ax34dacm372h33w2f20388d2-unit-uwsgi.service/uwsgi.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2017-05-11 06:30:04 BST; 22ms ago
  Process: 17726 ExecStop=/nix/store/sxzm5kva1gb0hxm60xvr45m3c5l84xlz-coreutils-8.27/bin/kill -INT $MAINPID (code=exited, status=1/FAILURE)
  Process: 17723 ExecStart=/nix/store/az6wrc71ki4gwshcn48969mlmy0cx28h-uwsgi-2.0.15/bin/uwsgi --uid uwsgi --gid uwsgi --json /nix/store/dprjm880mf5bi0d3yy5kf7pa094n6cah-serv
er.json/server.json (code=exited, status=1/FAILURE)
  Process: 17712 ExecStartPre=/nix/store/n2chrix2x9vg0ks57bsdlklmim9nm41n-unit-script/bin/uwsgi-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 17723 (code=exited, status=1/FAILURE)
   Status: "initializing uWSGI"
      CPU: 11ms

May 11 06:30:04 turingmachine uwsgi[17723]: detected max file descriptor number: 1024
May 11 06:30:04 turingmachine uwsgi[17723]: lock engine: pthread robust mutexes
May 11 06:30:04 turingmachine uwsgi[17723]: thunder lock: disabled (you can enable it with --thunder-lock)
May 11 06:30:04 turingmachine uwsgi[17723]: The -s/--socket option is missing and stdin is not a socket.
May 11 06:30:04 turingmachine kill[17726]: /nix/store/sxzm5kva1gb0hxm60xvr45m3c5l84xlz-coreutils-8.27/bin/kill: no process ID specified
May 11 06:30:04 turingmachine kill[17726]: Try '/nix/store/sxzm5kva1gb0hxm60xvr45m3c5l84xlz-coreutils-8.27/bin/kill --help' for more information.
May 11 06:30:04 turingmachine systemd[1]: uwsgi.service: Control process exited, code=exited status=1
May 11 06:30:04 turingmachine systemd[1]: Failed to start uwsgi.service.
May 11 06:30:04 turingmachine systemd[1]: uwsgi.service: Unit entered failed state.
May 11 06:30:04 turingmachine systemd[1]: uwsgi.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
