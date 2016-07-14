From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Thu, 14 Jul 2016 09:31:36 +0000
Message-ID: <16752.c232615142@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232615142
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to this part:

```
Besides, Android (Studio) can and wants to manage its own packages. The
current packaging approach doesn't allow such management. As a result
the package is unusable (see
https://github.com/NixOS/nixpkgs/issues/8650 and
https://github.com/NixOS/nixpkgs/issues/14903).
```

IMHO, we should add something like this to the end:

```
So in this version, $ANDROID_HOME is _not_ set, allowing android-studio
to deal with the Android SDK as it pleases (typically in $HOME/Android/Sdk).
```
