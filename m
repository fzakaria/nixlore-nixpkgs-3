From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Thu, 09 Feb 2017 23:27:13 +0000
Message-ID: <22600.c278809055@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278809055
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same applies to kbfs, which means we would no longer need to maintain a
separate package for that.

I did actually have a go (pardon the pun) at packaging the .deb earlier
today, but ran into an issue with patchelf, which seems to have some
trouble with go binaries (https://github.com/NixOS/patchelf/issues/66).
There is a suggested workaround at the bottom of the thread, but it only
seems to work partially in this case. Some of the keybase commands seem to
exec the binary directly (circumventing the wrapper), and then it crashes.

Someone more experienced might get farther...

On Feb 9, 2017 23:12, "Brian McKenna" <notifications@github.com> wrote:

I think that .deb archive now also contains their Electron desktop client.
If we switch to using their .deb then we'll also get access to that.

—
You are receiving this because you were mentioned.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278805489>, or mute
the thread
<https://github.com/notifications/unsubscribe-auth/AALa5TAN4yodzENNMwl84ZtWl2SBgj1iks5ra51AgaJpZM4L8roi>
.
