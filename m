From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 01 Oct 2016 16:25:06 +0000
Message-ID: <19047.c250921459@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250921459
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan If you refer to my remark about fork and pthreads, it's actually `unshare`'s limitation. You can look at how I workaround this in Ruby by calling imported `fork` instead of Ruby's builtin. You will know if you encounter it -- `unshare` will just fail. I think the best way to find out is with an experiment.

(notice that I don't know about Go runtime and haven't even used Go before, so, as I underline again, those might be non-issues)
