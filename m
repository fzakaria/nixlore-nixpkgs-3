From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken
Date: Sat, 11 Apr 2020 11:32:53 +0000
Message-ID: <84488.c612399466@nixpkgs.nixlore.dev>
In-Reply-To: <84488@nixpkgs.nixlore.dev>
References: <84488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84488#issuecomment-612399466
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Michael Raskin <notifications@github.com> writes:
>> Well, `liblinphone` package does seem to carry some executables. Maybe
>> one of these?
>
>you are right, how did you find it?

By being a reviewer of the Linphone update — I have read the comment about the package split that has occured upstream

>$ nix build -f channel:nixos-unstable liblinphone
>
>$ result/bin/linphonec
>2020-04-11 12:49:28:549 belr-error-Could not load grammar vcard_grammar because the file could n
>ot be located.
>2020-04-11 12:49:28:549 bctbx-fatal-Unable to load VCARD grammar.
>Aborted (core dumped)

Hmmm. Annoying. Different components put grammars in different places, and some only come with the desktop application. Hmm. Patching might be needed.
