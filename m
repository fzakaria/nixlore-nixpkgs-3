From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.arch: init at 4.11
Date: Tue, 18 Feb 2020 01:42:57 +0000
Message-ID: <80343.rc380418966@nixpkgs.nixlore.dev>
In-Reply-To: <80343.patch.615a77e3d615@nixpkgs.nixlore.dev>
References: <80343@nixpkgs.nixlore.dev> <80343.patch.615a77e3d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80343#discussion_r380418966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>        "threadpool_multiple_event_loops" # times out on slow machines
>        "get_passwd" # passed on NixOS but failed on other Linuxes
>        "tcp_writealot" # times out sometimes
> +      "ipc_closed_handle" # times out

this causes a lot of rebuilds... 5000+
