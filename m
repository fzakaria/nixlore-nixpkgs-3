From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: crash on meeting start
Date: Mon, 31 Oct 2016 04:22:29 +0000
Message-ID: <20008.c257211364@nixpkgs.nixlore.dev>
In-Reply-To: <20008@nixpkgs.nixlore.dev>
References: <20008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20008#issuecomment-257211364
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Ah, ok. I had goofed the formatting in the issue description. You should be able to see the log output there now.

The app seems to behave normally until this line.
```
zoom-us: pcm.c:2828: snd_pcm_area_copy: Assertion `src < dst || src >= dst + bytes' failed.
```
After some googling, this appears to be an issue with the alsa lib: there's an alsa-devel thread about this bug starting [here](http://mailman.alsa-project.org/pipermail/alsa-devel/2016-June/thread.html#108915).

There's also a small mention of the same bug on the page for Arch's zoom [here](https://aur.archlinux.org/packages/zoom/?comments=all) (scroll down the comment "pmig commented on 2016-05-02 14:51"), in which the user says "installing pulseaudio" made the issue go away. I guess I'll try that next, but I'm not super hopeful.
