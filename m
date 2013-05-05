From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: new package
Date: Sun, 05 May 2013 12:36:58 +0000
Message-ID: <502.c17451122@nixpkgs.nixlore.dev>
In-Reply-To: <502@nixpkgs.nixlore.dev>
References: <502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502#issuecomment-17451122
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, May 05, 2013 at 05:33:22AM -0700, Bjørn Forsman wrote:

> WTF just happened!? I built and ran this just fine but now suddenly I get this error when running spyder:
> 
> ```
> Cannot mix incompatible Qt library (version 0x40803) with this library (version 0x40804)
> Aborted
> ```
> 
> Building it again doesn't fix it. What kind of impurity is this? I noticed Qt was upgraded to 4.8.4 recently, but if spyder/pyside depends on Qt,  why doesn't it get rebuilt?

I bet for QT_PLUGIN_PATHS. Look for the thread about "Too much glue with env
vars".
