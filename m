From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Tue, 14 Nov 2017 03:38:00 +0000
Message-ID: <23518.c344136765@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-344136765
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a recursive grep of all my dot directories and files (`find . -maxdepth 1 -name '\.*' -type d -not -name '.' -not -name .bitcoin\* -exec grep -lr chromium {} \;`), and didn't find anything informative.  I also did an `strace` of the `plasmashell` executable while launching Chromium, and didn't see anything informative there either (though it was really noisy, so I could have missed something).  :-/
