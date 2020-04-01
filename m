From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Wed, 01 Apr 2020 17:37:14 +0000
Message-ID: <83881.c607390717@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-607390717
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the old discussion we did lack a proper way of dealing with deprecation. I think we do have one and that is called release notes and a way to revert to the old (potentially never desired behavior).  The change is listed in the category for breaking changes and has an almost copy-able line that enables the old mode of operation. (`If you depend on this you should set the option <literal>environment.homeBinInPath</literal> to <literal>true</literal>.`)

We have had two users (you and @xeji) of use this. I am not sure if @xeji was aware of the feature since he stated it comes from his dotfiles repo anyway.

The majority of people reacting to see seem to be against this PR - as far as you can trust GH reactions…
I am missing really good arguments why this is a good default for everyone. Ignoring the fact that it was default for many years now.

Once upon a time I also had a `~/bin` folder but ever since I switched to NixOS I like my scripts to be not mutable anymore… Not sure if that counts as a counter argument.
