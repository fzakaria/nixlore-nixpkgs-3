From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Sat, 06 Aug 2016 09:20:32 +0000
Message-ID: <17460.c238014492@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-238014492
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I think that's as good as it gets. SUID vs namespace is mutually exclusive, as I understand it, so that should be okay. The Yama security module is disabled in the common kernel config, but it overlaps with a feature grsecurity also provides (ptrace hardening, specifically preventing the ability to start ptracing an already running process), so we should actually be covered there as well.
