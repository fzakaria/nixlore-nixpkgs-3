From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Sat, 04 Apr 2020 19:56:57 +0000
Message-ID: <84233.c609081274@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-609081274
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir 

1. I understand wanting to minimize maintenance overhead. Some thoughts though -- this patch isn't actually from Fedora, it's from another package maintainer that maintains this patch for Nightly: https://github.com/xhorak/firefox-devedition-flatpak/blob/master/org.mozilla.FirefoxNightly/firefox-pipewire.patch. It actually just happens to apply on Stable. To me this lowers the risk - the patch is likely to be available well ahead of when it's needed here for Stable.

2. The issue on Bugzilla is basically that the change is wanted, but due to some complexity of their build system, is not really possible to enable upstream. I found [a reddit comment that provides additional context as well](https://www.reddit.com/r/firefox/comments/fj0y34/how_to_build_firefox_with_pipewire_screensharing/fkl6jyx/). [bugzilla explaining why this blocks pipewire/webrtc](https://bugzilla.mozilla.org/show_bug.cgi?id=1430775#c8)  and the [bugzilla explaining the blocking bug](https://bugzilla.mozilla.org/show_bug.cgi?id=1534615)

3. I can't speak to the other Fedora patches. (maybe relevant: https://src.fedoraproject.org/rpms/firefox/tree/master)
