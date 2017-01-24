From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: accept developmentPrefix and send `pip` output to stderr
Date: Tue, 24 Jan 2017 10:15:41 +0000
Message-ID: <22015.c274762725@nixpkgs.nixlore.dev>
In-Reply-To: <22015@nixpkgs.nixlore.dev>
References: <22015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22015#issuecomment-274762725
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRi it's a fair point. I'm not super familiar with the buildPythonPackage shellhook, so it's hard to answer. To be honest, it would be better if I didn't have to pass in anything special for this to work, because otherwise I'd have to modify each derivation I want to use. This optional param makes that easier, but still requires modification.

I've extracted just the `stderr` redirect change to #22086, since I doubt anyone objects to that change. I'll spend some more time with this shellHook and see if overriding it locally (or just working around the error) is too much trouble.
