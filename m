From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Sat, 16 Jan 2021 19:29:20 +0000
Message-ID: <85613.c761619955@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#issuecomment-761619955
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so a few minor things:
1. If you override the default user/group, it tries to create it for you which caused configuration conflicts for me. The way I've seen other services do this is to wrap it into `mkIf` so it's only created when left to the default value. If you want a custom user you then have to configure it properly yourself.

``` nix
users.users = mkIf (cfg.user == "rutorrent") {
  rutorrent = { ... };
};
```
2. I've been wondering if we even need the rtorrent socket PR. What if we just added `rtorrent` to `users.users.nginx.extraGroups`?
3. I tried to enable all the plugins and I got errors for `_task` and `_cloudflare` in the ruTorrent log tab. I was able to fix the `_task` errors by setting `services.phpfpm.pools.rutorrent.phpEnv.PATH` like [NextCloud](https://github.com/NixOS/nixpkgs/blob/caa725a6fdd5b914f9ac2978c2ed2771440fd4d9/nixos/modules/services/web-apps/nextcloud.nix#L518) does. Probably there's a better way of doing this but I tried to set it to `builtins.concatStringsSep ":" (getPluginDependencies cfg.plugins)` and that didn't work for some reason.
4. The target directory browser in "Add torrent" doesn't work when `$topDirectory = '/'` due to permission errors. We should probably make this configurable. Basically ruTorrent does not allow browsing directories that are not writable.

I'm done for today, but I'll try and see what I can come up with `initplugins.php`. We could possibly get the username(s) from the state directory (`profiles/users/*`) and execute `initplugins.php` for each of them. But this would have to be done after rtorrent starts because it has to communicate with rtorrent rpc. Maybe we could do it with `ExecStartPost=`?
