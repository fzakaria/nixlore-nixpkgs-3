From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Mon, 17 Aug 2015 18:26:35 +0000
Message-ID: <9247.c131917618@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-131917618
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to git-bisect the issue, but I had little success because the Firefox build is broken quite a lot and thus a lot of changes occur that are impossible to test. :disappointed: Here is what I got marking all broken build commits as "bad":

```
Bisect Rest:
8164d28 bad libpng: 1.6.16 -> 1.6.18

Bisect Log:
git bisect start
git bisect bad 234754cb0b511fd9095a20e592847ee075a808ba
234754c bad ghc: make sure the nokinds version is built with a deterministic version number
git bisect good f63fd63eb1e6900dbe4d9ce0db895f2af1d94939
f63fd63 good yaws: update from 1.99 to 2.0
git bisect bad 61b44f4ef70df9629f273929f0e5021d1a0105c9
61b44f4 bad haskell-pcap: override to fix undeclared dependency
git bisect bad a0f50b487e38a5dfae4d15d2404605d156239e09
a0f50b4 bad Merge pull request #9108 from titanous/libcec3
git bisect good eda4fd9be716a34e8dedc5929b2f50e54b58d620
eda4fd9 good gnome-video-effects: init at 0.4.1
git bisect good 34fbb4150044d50bdeea8c4ba97df7a7820b6c03
34fbb41 good ceph: Support newer git version
git bisect bad 980fee9fe0673a413553c2e2e7334e782bdca8de
980fee9 bad Merge pull request #9142 from hiberno/bump-rofi-pass
git bisect bad 863fa55cc183c35533cdfd73a8046a30f1085f2c
863fa55 bad Merge pull request #9102 from ts468/upstream.e19
git bisect bad f6c1004b2a64138f84bb03c9bf473151adfa50dd
f6c1004 bad firefox: Use more system libraries
git bisect bad 8164d28315eae1b0cb4aeb26f7dc3334e6ff9e69
8164d28 bad libpng: 1.6.16 -> 1.6.18
git bisect good 666629f30b0e740c2deb72d5539e9a93ca4ab61e
666629f good ceph-pre: Update
8164d28315eae1b0cb4aeb26f7dc3334e6ff9e69 is the first bad commit
```
