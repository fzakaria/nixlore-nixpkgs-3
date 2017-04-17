From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor command-not-found
Date: Mon, 17 Apr 2017 13:44:23 +0000
Message-ID: <24962.rc111743170@nixpkgs.nixlore.dev>
In-Reply-To: <24962.patch.5a5db609e5bd@nixpkgs.nixlore.dev>
References: <24962@nixpkgs.nixlore.dev> <24962.patch.5a5db609e5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24962#discussion_r111743170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -8,64 +8,87 @@
> [...]
>  
>  in
>  
>  {
> +  options.programs.command-not-found = {
> +
> +    enable = mkOption {
> +      default = true;

I would even argue to disable this at the moment, because the sqlite database is almost empty since 16.09:

16.03:
```
$ sqlite3 /nix/var/nix/profiles/per-user/joerg/channels/nixos/programs.sqlite "select count(*) from Programs;"
23209
```

16.09:
```
$ sqlite3 /nix/var/nix/profiles/per-user/joerg/channels/nixos/programs.sqlite "select count(*) from Programs;"
653
```

17.03:
```
$ sqlite3 /nix/var/nix/profiles/per-user/joerg/channels/nixos/programs.sqlite "select count(*) from Programs;"
343
```
