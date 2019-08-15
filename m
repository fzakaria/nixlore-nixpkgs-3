From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix doesn't like the hardened profile
Date: Thu, 15 Aug 2019 16:54:41 +0000
Message-ID: <64078.c521714638@nixpkgs.nixlore.dev>
In-Reply-To: <64078@nixpkgs.nixlore.dev>
References: <64078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64078#issuecomment-521714638
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 do you mean why it's incompatible or why its disabled? The former is because Nix relies on user namespacing for its sandbox; the latter is because unprivileged userns has been used for exploits in the past and so paranoia suggests disabling it by default in a hardened deployment.  Hardened deployments are routers and the like which should not be running arbitrary build instructions anyway. The idea is that if you want to build stuff, you actively relax the default.
