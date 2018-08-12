From: "lrittel" <lrittel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eagle heavily outdated
Date: Sun, 12 Aug 2018 14:53:57 +0000
Message-ID: <43695.c412348147@nixpkgs.nixlore.dev>
In-Reply-To: <43695@nixpkgs.nixlore.dev>
References: <43695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43695#issuecomment-412348147
X-GitHub-Login: lrittel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled across the same problem and also tried fixing the expression myself.
With [this](https://gist.github.com/rittelle/ba54ea900f0a9497b0edca116ce13dec) I am running into a locale related error:
```
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid
```
The expression from above results in the same error.

If we upgrade eagle here, I'd consider providing the old `eagle` package as an `eagle7` in case someone does not want to upgrade to the versions released after Cadsoft got acquired by Autodesk, as they require you to create an account.

Maybe @bjornfor can help here?

EDIT 1: Okay, I think, I arrived at probably the same error as @leo60228 : 
```
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
Could not initialize GLX
```

EDIT 2: Okay, I got it working! (Ok well, opening examples fails, but who does that anyways?)

The error from the first edit seems to be caused by a Qt version mismatch between Eagle and the system. My solution is to just use the system libraries ;) .
I've updated the gist to my working version.
I'm going to do some polishing first and then a PR.

@bjornfor : Shall I add myself as a maintainer?

EDIT 3: As promised: #44951
