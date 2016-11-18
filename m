From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Fri, 18 Nov 2016 05:26:47 +0000
Message-ID: <11762.c261451804@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-261451804
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It looks like arguments such as `-optl-Wl,'$ORIGIN'` are causing the problem.  It must be evaluating the variable when the response file is read, because it's passing -opt-Wl,'' to the compiler.

I'll see what I can do in cc-wrapper.

Thanks
