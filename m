From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Tue, 31 Jul 2018 18:51:28 +0000
Message-ID: <44183.c409328969@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409328969
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno I've been bisecting it in my spare time, no culprit yet though.

I had no luck with sysrq other than rebooting and possibly disk sync.  I couldn't get back control or get any output.  In the case that journald writes something out, it just looks like xorg is failing to start without any error messages.

`drm.debug=0x3f` will be my next step if I don't find anything obvious in bisection.
