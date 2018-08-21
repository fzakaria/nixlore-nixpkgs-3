From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 7.7 -> 9.1.2
Date: Tue, 21 Aug 2018 02:47:02 +0000
Message-ID: <44951.c414532080@nixpkgs.nixlore.dev>
In-Reply-To: <44951@nixpkgs.nixlore.dev>
References: <44951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44951#issuecomment-414532080
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found what's wrong. The $LOCALE_ARCHIVE on NixOS 18.03 is incompatible (EDIT: too old -> incompatible). It works when the application is wrapped with ```LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive``` when ```${glibcLocales}``` is from master.

It appears $LOCALE_ARCHIVE is set globally on NixOS. I don't know if there is a policy against wrapping applications with $LOCALE_ARCHIVE, but in this case it would definitely fix an impurity.
