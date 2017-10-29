From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Sun, 29 Oct 2017 01:03:41 +0000
Message-ID: <29234.c340230209@nixpkgs.nixlore.dev>
In-Reply-To: <29234@nixpkgs.nixlore.dev>
References: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-340230209
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched around on the issue you mentioned. Rather interesting how common this is!

The command `loginctl enable-linger $USER` will retain the session after ssh disconnect.  This means, for my case, the procedure is:

1. connect via SSH
2. enable-linger
3. screen/tmux
4. detach
5. connect with mosh

to establish a persistent session.

From what I see, the issue I encountered is not a NixOS issue. As @Mic92 mentions the issue is with mosh.
