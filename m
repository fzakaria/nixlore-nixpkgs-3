From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Mon, 15 Jun 2020 23:15:07 +0000
Message-ID: <88698.rc440496945@nixpkgs.nixlore.dev>
In-Reply-To: <88698.rc440495178@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.rc440495178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r440496945
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    u-msgpack-python
> +    watchdog
> +  ] ++ stdenv.lib.optionals stdenv.isLinux [
> +    sdnotify
> +    systemd
> +  ];
> +
> +  makeWrapperArgs = [

IIRC, they are necessary because it shells out to another process, so PYTHONPATH needs to be set in the wrapper

for the Qt args, that's the current best practice using Qt + python
