From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 08 Sep 2013 18:17:17 +0000
Message-ID: <792.c24026145@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-24026145
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, myEnvFun is a really cool tool for creating short-lived environments (you enter it, do work, and exit). But we also have the nix system profile, default profile and user profile for longer-lived environments. And I think that it is up to the user to choose in what scope they want to install things. Developers shouldn't force any particular usage pattern.

I think that, ideally, all programs and modules for any language should be useable from both the nix profiles and from myEnvFun setups. I realize that it is very difficult to achieve this and staying pure. That said, this is my attempt to do that for Python, and I think it has negligible impact on purity.
