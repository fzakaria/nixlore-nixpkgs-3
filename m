From: "andreacoradi" <andreacoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Sun, 27 Dec 2026 00:07:36 +0000
Message-ID: <546102.c8107089121@nixpkgs.nixlore.dev>
In-Reply-To: <546102@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#issuecomment-8107089121
X-GitHub-Login: andreacoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this package and noticed that putting `lua` as input in the derivation, uses a lua too new for mpv, and `libmpv.so.2` is therefore not linked with it.
Replacing the two `lua` inputs to `lua5_2_compat` fixes it for me.
