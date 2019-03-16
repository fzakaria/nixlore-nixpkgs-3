From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Sat, 16 Mar 2019 15:57:48 +0000
Message-ID: <56423.rc266205914@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc263996291@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc263996291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r266205914
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/unit-rootless.patch b/pkgs/servers/http/unit/unit-rootless.patch
> @@ -0,0 +1,24 @@
> [...]
> +--- a/src/nxt_process.c
> ++++ b/src/nxt_process.c
> +@@ -136,7 +136,7 @@ nxt_process_start(nxt_task_t *task, nxt_process_t *process)
> +
> +     nxt_random_init(&thread->random);
> +
> +-    if (init->user_cred != NULL && getuid() == 0) {
> ++    if (init->user_cred != NULL) {

@Izorkin You marked this as resolved, but I don't think I see the comment anywhere. Can you point me to it?
