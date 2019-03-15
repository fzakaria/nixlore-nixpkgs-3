From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Fri, 15 Mar 2019 21:26:06 +0000
Message-ID: <57602.c473446348@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-473446348
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could actkbd or acpid used instead?

I do not have any preference here, it was simply meant as a list of software that could be useful (I took if from [Drew's blog post](https://drewdevault.com/2019/03/11/Sway-1.0-released.html)). I also didn't plan to integrate this into the `sway` module if that was your concern (not sure if I'm interpreting your comment correctly).

> If so, I would like to add brightness control defaults to actkbd, like we already have for sound control `sound.mediaKeys.enable = true;`

Might be a good idea if we already have this for sound. But since this is a generic solution that should work with both Wayland and X11 we should not put it in the `sway` module (but that was probably not your intention anyway).

> Don't see it in nixpkgs.

Only the checked entries (checkbox) are already in nixpkgs.

> What benefits it brings? sway is capable to run applications on start by itself.

That's a valid concern.
I'm not using user units - it's mainly useful for people who already use them. I assume the main advantages are to automatically launch sway on a TTY (like with `.bashrc`), "dependency management" (other systemd user units) and we could better integrate it into nixpkgs than via the sway configuration (though I'm not sure how useful it would actually be - but it could be implemented in a generic and standardized way I guess).

(**Edit:** Also, please note that this is only a collection of possible improvements (that often require further discussion).)
