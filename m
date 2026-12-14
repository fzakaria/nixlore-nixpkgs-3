From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Mon, 14 Dec 2026 17:23:23 +0000
Message-ID: <520196.rc4917172358@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.1a09df7ffeab@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.1a09df7ffeab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917172358
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214172323.XBUufjZ_t3jMOKheGodNibXE4uSjDCHVba4jdQWLXps@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  httpx,
> +  pillow,
> +  psutil,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {

rosbag-resurrector is broken. Its build fails the runtime dependency check with websockets not installed. Upstream's 0.9.0 lists websockets, httpx and Pillow as runtime dependencies. The PR leaves out websockets and puts the other two only in the test inputs. The PR's green checks don't build packages, which is how this slipped through.
