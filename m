From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Mon, 10 Jul 2017 19:29:17 +0000
Message-ID: <27224.c314209832@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-314209832
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing oxygen with nix-env does not solve that issue.

`oxygen` is not used by KF5 applications. Does it work with `breeze-icons`? You will probably also have to set up a Qt 5 theme using, e.g. `qt5ct` to select a platform integration. The default platform integration shipped with Qt 5 doesn't use icons AFAICT.

> The 'invalid parent' error also happens when running in a plasma5 environment.

Is this really the ultimate cause? When kmail starts, I get lots of warnings about "invalid parent" due to kwallet, but everything proceeds to start. I wonder if it is just reporting the last message as the "error".
