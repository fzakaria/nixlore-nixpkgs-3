From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: init at 1.42.2
Date: Fri, 17 Mar 2017 13:33:43 +0000
Message-ID: <23922.c287354640@nixpkgs.nixlore.dev>
In-Reply-To: <23922@nixpkgs.nixlore.dev>
References: <23922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23922#issuecomment-287354640
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I put PNG icon, it works, but not the SVG. @ttuegel please help! :) wrapQtProgram doesn't make any change.

You still need `wrapQtProgram` or your users will get segfaults randomly.

I see you did include `qtsvg`, but is the `.pro` linking against it? If the PNG works, but not the SVG, that suggests qmake is building the PNG into the executable by mistake; you can check the `.pro` for that too, I believe.
