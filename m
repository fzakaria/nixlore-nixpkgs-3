From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Thu, 12 Mar 2020 07:26:23 +0000
Message-ID: <80904.c598044278@nixpkgs.nixlore.dev>
In-Reply-To: <80904@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#issuecomment-598044278
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being a little late to the party obviously doesn't give me much right to complain but there is one regression from this change - the additional restrictions implied by `DynamicUser` should be added back:

> If DynamicUser= is enabled, RemoveIPC= and PrivateTmp= are implied (and cannot be turned off). This ensures that the lifetime
           of IPC objects and temporary files created by the executed processes is bound to the runtime of the service, and hence the lifetime of the dynamic
           user/group. Since /tmp/ and /var/tmp/ are usually the only world-writable directories on a system this ensures that a unit making use of dynamic
           user/group allocation cannot leave files around after unit termination. Furthermore NoNewPrivileges= and RestrictSUIDSGID= are implicitly enabled (and
           cannot be disabled), to ensure that processes invoked cannot take benefit or create SUID/SGID files or directories. Moreover ProtectSystem=strict and
           ProtectHome=read-only are implied,
