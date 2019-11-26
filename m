From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System partly frozen
Date: Tue, 26 Nov 2019 15:56:43 +0000
Message-ID: <72984.c558694864@nixpkgs.nixlore.dev>
In-Reply-To: <72984@nixpkgs.nixlore.dev>
References: <72984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72984#issuecomment-558694864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get similar issue on GNOME Shell (Intel graphics), shell not reacting to input. I can use `ctrl`-`alt`-`f1` to switch to TTY and kill Shell from there.

I though https://gitlab.gnome.org/GNOME/mutter/issues/750 might be responsible because I saw those messages in journal but they were apparently unrelated and caused by the switch to TTY (applying https://gitlab.gnome.org/GNOME/mutter/commit/446bd04b6c5c63b71cd90b8664e5442be43bfaaa.patch did not help, except to get rid of the journal messages).

For me, the issue occurs when I run some resource intensive build, so lack of CPU or memory resources could be at fault.
