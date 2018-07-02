From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Mon, 02 Jul 2018 12:41:59 +0000
Message-ID: <42548.c401791552@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-401791552
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm weird, what did you change between the working and the non-working machine?

The non-working tries to load `libkcm-input.so`, but the KCM was renamed to `libkcm-mouse.so`, before the 5.13 release...: https://github.com/KDE/plasma-desktop/commit/8f7a827f70174e50f21a0af60cb8b17b91948d31#diff-42f1c9ddf5f75cbbcbf4ea2b5c5e49b2

Your working machine loads the correct kcm, the `libkcm-mouse.so`. I don't know why that is happening, maybe some configuration file somewhere?
