From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: update service units from upstream
Date: Fri, 23 Dec 2016 20:31:08 +0000
Message-ID: <21326.c269042327@nixpkgs.nixlore.dev>
In-Reply-To: <21326@nixpkgs.nixlore.dev>
References: <21326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21326#issuecomment-269042327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich read first paragraph, why i want to keep socket activation. If both are enabled, systemd already allocates the socket before starting any service. Unix socket connections can be established and are handled by docker as soon as it start up - same thing happens if docker is restarted (no connection lost). `enableOnBoot` finally starts docker as part of the `multi-user.target` to start container with property `restart=always`  set. Socket activation has nothing to do container networking - if you take a look at the error message, it fails to load kernel modules for bridges and Nat, because it cannot find modprobe.
I am not sure if this is the reason why network setup failed because usually calling iptables or creating bridges automatically load the corresponding modules. For me it seems that most of the people reporting this issue actually ran into service timeouts, this is also addressed by this pull request.
