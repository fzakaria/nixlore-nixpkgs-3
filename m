From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Mon, 02 Jan 2017 08:49:15 +0000
Message-ID: <21566.c269945810@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269945810
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BUT, there is no "Transient hostname" line, even after sudo hostname foo. That surprised me.

It turns out that hostnamectl caches the "Transient hostname" for a few minutes (5?). Eventually it picks up the value from "sudo hostname foo".
