From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 14:57:40 +0000
Message-ID: <17460.c237579317@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237579317
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz so to be clear, without grsecurity you're getting network, PID, and user namespacing? (I'd expect the SUID sandbox to be off in any case, unless you've convinced Nix to start accepting suid executables in the Store). I'm unaware of any PaX/grsecurity restriction that interferes with unprivileged namespaces. Per my testing, grsecurity is compatible with all the sandboxing features used by chromium (including the suid sandbox).
