From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio package broken (on hardened NixOS)
Date: Wed, 06 May 2020 00:40:30 +0000
Message-ID: <86993.c624381066@nixpkgs.nixlore.dev>
In-Reply-To: <86993@nixpkgs.nixlore.dev>
References: <86993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86993#issuecomment-624381066
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   The platformio package seems to be broken.
>
>   It seems like this might have to do with the hardening features of NixOS
>   hardened.

My guess is that in order to be able to enter the fhsenv, we need the user_ns functionality.

What happens if you try what was suggested:

`sudo sysctl -w kernel.unprivileged_userns_clone=1`

Can you then do it?
