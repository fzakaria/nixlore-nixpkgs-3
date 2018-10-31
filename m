From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Wed, 31 Oct 2018 17:22:41 +0000
Message-ID: <48378.c434775014@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434775014
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from IRC:
```
17:04 <Mic92> gchristensen: I guess you need to hurry up if you want a rust port :)
17:06 <gchristensen> Mic92: of hydra? :)
17:06 <Mic92> gchristensen: for activation scripts.
17:06 <gchristensen> aw
17:13 <gchristensen> Mic92: just not so convinced on porting from perl -> python, really. porting is dangerous I think, and I'd rather do it as few times as possible.
17:13 <gchristensen> especially when the dbus bindings are apparently  actively discouraged and not great.
17:14 <Mic92> gchristensen: To be honest I don't expect them to break.
17:14 <gchristensen> obviously not ;)
17:15 <Mic92> gchristensen: also if we really want, we can still shell-out busctl instead.
17:15 <Mic92> or systemctl for that matter
17:16 <gchristensen> that does address the dbus concern but not the general danger
17:16 <gchristensen> I would at least like @edolstra to assign someone to review it
17:17 <Mic92> gchristensen: this sounds like FUD too me. The responsibility is still contained. The systemd update that just went through changed way more things and had less reviews.
17:19 <gchristensen> I have been bitten by rewrites. This is the most critical juncture of nixos. I'm not saying no, I'm asking for great care
```
