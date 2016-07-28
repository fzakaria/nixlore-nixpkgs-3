From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Thu, 28 Jul 2016 12:32:48 +0000
Message-ID: <17320.c235880967@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-235880967
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj @peterhoeg Thanks for your comments!

I have renamed the option to `useInotify` as @peterhoeg suggested.

I have pushed a new commit which enables syncthing-inotify as a user service, as well. The tricky part there has been the dependency with syncthing: Because the system service had the same name as the user service, I had some issues which I have solved by appending an "@" to the system services (both syncthing and syncthing-inotify).

I can personally verify the system services are properly working.
@rnhmjoj could you please verify syncthing-inotify works as a user service?

Many thanks in advance!
