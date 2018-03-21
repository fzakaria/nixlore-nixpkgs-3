From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond: broken build
Date: Wed, 21 Mar 2018 14:08:28 +0000
Message-ID: <37548.c374949234@nixpkgs.nixlore.dev>
In-Reply-To: <37548@nixpkgs.nixlore.dev>
References: <37548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37548#issuecomment-374949234
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like instead of reverting the commit adding `libtool` back to `propagatedBuildInputs` of guile fixes this build failure as well. If `guile-config` is any indication it does indeed seem to be required for linking to guile:

```shell
$ guile-config link
 -pthread -L/nix/store/05hmgk2niafrm93608l5rpc7xswv3cqi-guile-1.8.8/lib -lguile -lltdl -lgmp -lcrypt -lm -lltdl
```

(`ltdl` is part of libtool)
