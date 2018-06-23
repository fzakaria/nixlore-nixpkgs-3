From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 2.0.0.5163 -> 2.0.0.5225
Date: Sat, 23 Jun 2018 19:12:07 +0000
Message-ID: <42448.c399701885@nixpkgs.nixlore.dev>
In-Reply-To: <42448@nixpkgs.nixlore.dev>
References: <42448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42448#issuecomment-399701885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42448&attempt_id=25205f6a-a682-41a5-8f24-e1e7c763359d)

Attempted: sonarr

Partial log (click to expand)
```
monitor.c:472:22: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  mono_gchandle_free ((guint32)mon->data);
                      ^
monitor.c: In function 'mono_monitor_get_object_monitor_gchandle':
monitor.c:1122:10: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
   return (guint32)mon->data;
          ^
building of '/nix/store/g8zzsircmw4q790n036n9xr71dfvr53z-mono-5.8.0.108.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mp1b31vyvhnacx3ra0yvg3fqq6i1fsgy-sonarr-2.0.0.5225.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mp1b31vyvhnacx3ra0yvg3fqq6i1fsgy-sonarr-2.0.0.5225.drv' failed
```
