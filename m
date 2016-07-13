From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 11:41:24 +0000
Message-ID: <16752.c232330930@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232330930
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the FHS userenv/chroot should make a difference as to where the SDK is located (in read-only nix store or not). The FHS chroot just appears to have a traditional filesystem layout, but that doesn't make every directory writeable.

I tried running existing android-studio with a modified expression, to remove $ANDROID_HOME (was: `ANDROID_HOME="${androidsdk}/libexec/android-sdk-linux/"`). Now I don't see any complaints about read only Nix store. Android studio simply suggests to use ~/Android/Sdk and downloads a bunch of stuff there. And then one time I have to specify that path manually during setup wizard.

(Of course, still fails to run mksdcard, but this PR doesn't change that.)

@edwtjo: Any thoughts on the ANDROID_HOME setting (a46065ce80ad92e722cd4a1b205e3e8231985c21)?
