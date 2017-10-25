From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Wed, 25 Oct 2017 17:16:33 +0000
Message-ID: <30789.c339403473@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339403473
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus, under my profile, there were two different versions of Qt available

This is a huge tar pit for NixOS users: our Qt infrastructure in Nixpkgs does not play nice with `nix-env` at all. It's better than it used to be: at least Qt 5.6 and Qt 5.9 can peacefully coexist. The root problem is: upstream Qt _claims_ that libraries and plugins are compatible between different minor versions, e.g. 5.9.1 to 5.9.2, but this is, at best, an outright lie. If we believe the lie, some things break. (That's the current situation.) If we disbelieve the lie, other things break.
