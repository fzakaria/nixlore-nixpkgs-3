From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Mon, 02 Oct 2017 17:57:42 +0000
Message-ID: <18825.c333613685@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-333613685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nsenter` should not be the default. Because having a separate stderr/stdout is only a special case.
You can still do `2>/dev/null` within `systemd-run`. Attaching to container with the full context including cgroups, seccomp, selinux, apparmor etc is more important in my opinion to avoid privilege escalation.
