From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Thu, 24 Mar 2016 18:31:18 +0000
Message-ID: <13941.c200961551@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-200961551
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a bug for upstream to want the best performance on the build host. If the "fix" is always to strip the flag, then we might as well do it preemptively.

On a related note, are there any benefits to explicitly specifying a generic target arch, like x86_64? If so, I can see replacing march=native with a generic target being a sensible alternative to stripping.
