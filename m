From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken
Date: Sat, 11 Apr 2020 10:58:01 +0000
Message-ID: <84488.c612393167@nixpkgs.nixlore.dev>
In-Reply-To: <84488@nixpkgs.nixlore.dev>
References: <84488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84488#issuecomment-612393167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:
> Well, `liblinphone` package does seem to carry some executables. Maybe
> one of these?

you are right, how did you find it?

neither nix search nor grep nixpkgs does find it

$ nix search linphone
* nixpkgs.bctoolbox (bctoolbox-0.6.0)
  Utilities library for Linphone
* nixpkgs.linphone (linphone)
  Open Source video SIP softphone

$ nix build -f channel:nixos-unstable liblinphone

$ result/bin/linphonec
2020-04-11 12:49:28:549 belr-error-Could not load grammar vcard_grammar because the file could n
ot be located.
2020-04-11 12:49:28:549 bctbx-fatal-Unable to load VCARD grammar.
Aborted (core dumped)

it crashes both with or without X
