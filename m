From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 19:16:00 +0000
Message-ID: <56227.c469820661@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469820661
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will probably rebase this PR on top of an edited #56109, though, just to show the connection clearly.

Done. Also fixed the `.extra` issue in the most sensible way, IMHO.

I named the option from #56109 "extraScope" because it what it does, it adds extra stuff into scope. I.e. it is not "scopeOverrides" because it doesn't really override anything: `callPackage`'s `extra` and `.override` arguments are, by design, of higher priority.
