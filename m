From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.43.0 -> 1.44.6, fixes CVE-2019-1010238
Date: Tue, 22 Oct 2019 12:21:58 +0000
Message-ID: <71571.c544935676@nixpkgs.nixlore.dev>
In-Reply-To: <71571@nixpkgs.nixlore.dev>
References: <71571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71571#issuecomment-544935676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is upstream is trying to prune deprecated APIs. Unfortunately, pygtk is still reaching at us from its grave. On #gnome-hackers channel, there was someone volunteering to perform post-mortem rejuvenation for pygtk. Until then, reverting the removal commit sounds good.
