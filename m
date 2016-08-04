From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 18:09:13 +0000
Message-ID: <17460.c237635551@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237635551
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to summarize this so far:

1) Without grsecurity Chromium is happy using user-namespaces sandbox

2) With grsecurity, since user-namespaces doesn't work, it tries to fall back on the setuid sandbox

3) The setuid sandbox is not installed as setuid bit set in nix, so it fails

4) passing -disable-setuid-sandbox causes it to not try to start the setuid sandbox

Is it possible to install the setuid sandbox still?  I think they keep it around in the chromium codebase for CrOS, but it might be hard to get it in a vanilla linux build
