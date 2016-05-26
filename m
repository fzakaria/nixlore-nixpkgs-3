From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 11:48:14 +0000
Message-ID: <15693.c221849512@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221849512
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg what I mean is that you could set `TMUX_TMPDIR` in the environment and not generate a wrapper at all. Nixpkgs packages should be as close to vanilla as possible; if the user wants to store all sockets etc under `XDG_RUNTIME_DIR` (which I agree with, btw), they can do so via their shell init (or by using your module).
