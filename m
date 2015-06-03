From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Wed, 03 Jun 2015 15:22:43 +0000
Message-ID: <8143.c108481128@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-108481128
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it working for me too, hm. One idea I can think of is:

1) Recompile SDDM with "-g"
2) Replace helper with a script running `gdbserver` on the helper.
3) Start SDDM
4) Connect to `gdb` from the other terminal
5) Trace-trace-trace; we can at least find a particular place where it exits.

We have proper user and home created by NixOS, but maybe there's a permissions problem or something else...
