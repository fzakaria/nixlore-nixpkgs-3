From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Tue, 22 Sep 2015 08:11:43 +0000
Message-ID: <8143.c142208487@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-142208487
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped the sddm version in my tree to 12.0 and the issue is still there. I get this from jourmalctl :

```
Sep 22 07:27:19 nixos kernel: .sddm-greeter-w[869]: segfault at 40 ip 00007f2537c4ad21 sp 00007ffc1bfcc2b0 error 4 in libX11.so.6.3.0[7f2537c0a000+137000]
Sep 22 07:27:21 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:24 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:27 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:30 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:33 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:37 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:40 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:42 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:42 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:43 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:46 nixos kernel: cfg80211: Calling CRDA to update world regulatory domain
Sep 22 07:27:49 nixos kernel: cfg80211: Exceeded CRDA call max attempts. Not calling CRDA
Sep 22 07:27:49 nixos kernel: .sddm-greeter-w[943]: segfault at 40 ip 00007f07425a9d21 sp 00007ffe276ee830 error 4 in libX11.so.6.3.0[7f0742569000+137000]
Sep 22 07:28:15 nixos kernel: cfg80211: Exceeded CRDA call max attempts. Not calling CRDA
Sep 22 07:28:15 nixos kernel: cfg80211: Exceeded CRDA call max attempts. Not calling CRDA
Sep 22 07:29:36 nixos kernel: .sddm-greeter-w[997]: segfault at 19 ip 00007fe9208b293a sp 00007fff7b1df810 error 4 in libc-2.21.so[7fe92083c000+196000]
```

I switched to a console and restarted the display-manager systemd unit and it segfaulted each time and only a black screen appeared.
