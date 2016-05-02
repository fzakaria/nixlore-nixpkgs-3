From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Mon, 02 May 2016 17:20:20 +0000
Message-ID: <14697.c216300498@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-216300498
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. libGL-like solution, i.e. let NixOS extend $LD_LIBRARY_PATH by a directory with libnss plugins symlinked into place.

I played around with this, and its workable (on NixOS) without recompiling glibc. The main issue here is that creating a `systemd --user` session is apparently done by systemd by first dropping privileges and then running the user daemon in the environment specified by the `user@` unit. For users that don't exist on the local system, the first step fails unless PID 1 itself is able to find the nss module. So I had to put the `LD_LIBRARY_PATH` export directly into the stage 2 init script.

I could try and create a PR from this if you think its a viable solution.

> security implications – any user can override such variables;

Isn't that always the case? On any distribution, users can override `LD_LIBRARY_PATH` and make programs load different versions of nss modules. So all security issues that could occur in NixOS using this approach could also occur anywhere else...
