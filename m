From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: clear the notify state when a container starts again
Date: Mon, 14 Dec 2026 11:51:09 +0000
Message-ID: <601372.rc4912518399@nixpkgs.nixlore.dev>
In-Reply-To: <601372.rc4906866010@nixpkgs.nixlore.dev>
References: <601372@nixpkgs.nixlore.dev> <601372.rc4906866010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601372#discussion_r4912518399
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -2169,6 +2169,12 @@ def start(self) -> None:
>          self.machine_sock = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_DGRAM)
>          self.machine_sock.bind(str(self.machine_sock_path))
>  
> +        # clear state of the previous start, in case of a restart
> +        with self._notify_lock:
> +            self._notify_ready = False
> +            self._notify_leader_pid = None
> +        self.__dict__.pop("get_systemd_process", None)

i added it there now. (still in start too - in case a new one starts before an earlier one had stopped.)
