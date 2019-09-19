From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Thu, 19 Sep 2019 21:19:03 +0000
Message-ID: <68035.c533313231@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-533313231
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For things in `share/applications` I'd like something that can fix https://github.com/NixOS/nixpkgs/issues/53111, so absolute paths won't be avoided in certain cases. How about we have best of both in one hook? Default `autoPatchDesktopFiles` can fixup things in `share/applications` basenamed but make things in `etc/xdg` absolute. And we can have two functions so people can make them absolute or basenamed manually?
