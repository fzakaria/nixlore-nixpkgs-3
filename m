From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 26 Jul 2017 14:56:14 +0000
Message-ID: <9415.c318079023@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-318079023
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou I don't know `libglvnd`, but you can certainly change your application (technically probably a wrapper script you have around it) to call `ldconfig` at startup-time, and parse its output to automatically determine which libraries you should `LD_PRELOAD`.

If you do that, please share your work here!
