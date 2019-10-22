From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texmaker: use wrapQtAppsHook
Date: Tue, 22 Oct 2019 15:25:03 +0000
Message-ID: <71675.c545017107@nixpkgs.nixlore.dev>
In-Reply-To: <71675@nixpkgs.nixlore.dev>
References: <71675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71675#issuecomment-545017107
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I change the texmaker derivation along the lines of the patch mentioned in the other issue (83709b0), i.e. replace the `preConfigure` stuff by `qmakeFlags` and `placeholder`, it builds on master, and the result does contain the desktop file, icon and metainfo. I suppose there is some broken shell expansion / quoting to blame here.

I could add another commit that fixes this for texmaker (avoiding shell quoting is a good idea anyway), or open a new PR.
