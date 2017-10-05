From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Thu, 05 Oct 2017 20:48:58 +0000
Message-ID: <30128.rc143053109@nixpkgs.nixlore.dev>
In-Reply-To: <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143053109
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -31,7 +31,17 @@ in
> [...]
> +
> +        nowlocker = mkOption {
> +          default = null;
> +          example = "i3lock -i /path/to/img";
> +          type = types.nullOr types.string;
> +
> +          description = ''
> +            The script to use when manually locking the computer with `xautolock -locknow`.

I believe
```
`xautolock -locknow`
```
here should be
```
<command>xautolock -locknow</command>
```
since the description is interpreted as docbook code.
