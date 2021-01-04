From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Mon, 04 Jan 2021 13:58:59 +0000
Message-ID: <60434.c753989853@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-753989853
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from #57602, I drop a little comment on this issue:

Firstly, I am not sure I understand why something particular should be done regarding the location of `swaybg`. Sway effectively runs fine even without `swaybg`, one just loses the ability to set backgrounds. Besides, the default configuration contains references to other tools that do not get similar treatment (`alacritty`, `dmenu`, `swaymsg`, `swaynag`).

Assuming one wants to provide a path for `swaybg`, I don't think the trick with `PATH` is appropriate in this context. The main reason is that is it leaks through sway to anything that it launches, and that makes no sense because it pollutes the environment of other programs.

It there has to be a link to an explicit version of `swaybg`, maybe a better option would be to provide a basic configuration file for that and make the wrapper call sway with that configuration explicitly ?
