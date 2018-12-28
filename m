From: "albfan" <albfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Fri, 28 Dec 2018 08:11:45 +0000
Message-ID: <53000.c450314391@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-450314391
X-GitHub-Login: albfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the patch to build vala with valadoc without graphviz avaliable

https://gitlab.gnome.org/GNOME/gitg/commit/0cfd07f8ab8b2c9e210bb537ac15283ce8c746c2

We use it for a while but finally remove it as we want to keep in sync with fixes and improvements on vala, and there's no interest to maintain that upstream.

Makes sense as build a project and build docs for a project can be done in different jobs. Our idea is to use a docker image with a recent distro to build docs.

From a distro perspective not sure what is the correct approach
