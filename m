From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 09:22:36 +0000
Message-ID: <9656.c137686827@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137686827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still works, right? I'm not sure regular users should have a permission (by default) to disable OOM killer for processes...

The need for that is more of an upstream question. IMHO a reasonable OOM killer seems rather unlikely to kill something that uses very little memory (a screen locker should). Otherwise, a different user might try to unlock by exhausting memory, and I imagine many DOS-type attacks can also exhaust memory, perhaps even without authentication.
