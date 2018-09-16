From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sun, 16 Sep 2018 11:48:49 +0000
Message-ID: <24563.c421751879@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-421751879
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub search results: [`ksmserverrc`](https://github.com/KDE/kde-workspace/search?q=ksmserverrc) and [`SESSION_PREVIOUS_LOGOUT`](https://github.com/KDE/kde-workspace/search?q=SESSION_PREVIOUS_LOGOUT) (`"saved at previous logout"`).

**EDIT**: And here's [where the entries are written](https://github.com/KDE/kde-workspace/blob/257b997132217fd73a1b3be14db49735b64235e7/plasma-workspace/ksmserver/server.cpp#L933-L963) and [what computes the program path](https://github.com/KDE/kde-workspace/blob/257b997132217fd73a1b3be14db49735b64235e7/plasma-workspace/ksmserver/client.cpp#L141-L147).

**EDIT2**: removing `ksmserverrc` and disabling session restore worked for me :tada:
