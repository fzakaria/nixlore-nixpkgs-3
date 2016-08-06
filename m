From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Sat, 06 Aug 2016 23:22:21 +0000
Message-ID: <17460.c238054077@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-238054077
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being a bit late on this, but you won't need either the SUID or the namespace sandbox in grsecurity, because the whole reason why it needs root or user namespaces is to chroot/setuid/setgit to an unprivileged user. I think a RBAC policy for the sandbox created using learning mode should be enough to have an effective layer 1 sandbox (the layer 2 sandbox still uses seccomp-BPF, which I think shouldn't be an issue with grsecurity) without the need to make it setuid or use user namespaces.
