From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Tue, 10 Mar 2020 16:35:41 +0000
Message-ID: <80904.c597185868@nixpkgs.nixlore.dev>
In-Reply-To: <80904@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#issuecomment-597185868
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I've tried getting this to work with `StateDirectory` now, but no luck :/ For security reasons, when `DynamicUser=true`, the actual files are put in the `/var/lib/private/haproxy` directory and `/var/lib/haproxy` is just a symlink to it. If the `/var/lib/haproxy` directory exists before `haproxy` is run, the service exits with a failure:
```
haproxy.service: Failed to set up special execution directory in /var/lib: File exists
haproxy.service: Failed at step STATE_DIRECTORY spawning /nix/store/xxxx-haproxy-2.0.10/sbin/haproxy: File exists
```
Therefore we end up with a chicken-or-egg problem here where the service needs the secrets to start, but refuses to start when the files are already there.

I also tried putting the files directly into `/var/lib/private/haproxy`, which also didn't work, since permissions are only adjusted on first service start - if the files are sent again after the service has been started once, it will fail to start again due to insufficient permissions. Had this worked, it still wouldn't have been a pretty solution - having to specify different paths for where to put files and where to access them from, which would require hard-coding the access path, etc.

Curiously, specifying `users.users.haproxy.extraGroups = [ "keys" ];` works, but this is because the `haproxy` user is then created (uid 1000 in my case), which is pretty bad and completely negates `DynamicUser`.

With all this in mind, I don't really see any other options than going forward with this PR, unless someone else knows a better way.
