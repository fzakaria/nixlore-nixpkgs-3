From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] KSystemLog crashes when launched from menu
Date: Tue, 25 Feb 2020 16:45:27 +0000
Message-ID: <80711.c590955054@nixpkgs.nixlore.dev>
In-Reply-To: <80711@nixpkgs.nixlore.dev>
References: <80711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80711#issuecomment-590955054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel : I have done some digging, and it seems adding a `X-KDE-SubstituteUID=false` to the desktop file resolves the issue. On Arch Linux setups, `ksystemlog` asks for a privilege escalation, this might be why there is a `suid` on the desktop file.
