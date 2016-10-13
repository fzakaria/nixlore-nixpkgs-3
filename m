From: "davorb" <davorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Thu, 13 Oct 2016 07:25:16 +0000
Message-ID: <19362.c253435639@nixpkgs.nixlore.dev>
In-Reply-To: <19362@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#issuecomment-253435639
X-GitHub-Login: davorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I think what's happening is that `./autogen.sh` is failing, and that's why you're seeing the patch-messages. I have no idea where they are coming from

I just tried rebuilding it, and while the autoreconfPhase took a surprisingly long time (minutes), it _did_ build on my system. I'll try building it on a fresh install of NixOS on a virtual machine later today, and see if that changes anything. In any case, I'm reasonably sure that it's autogen that's causing all of these issues.

https://gist.github.com/davorb/9b1d43e9911146d957e3449313675b65
