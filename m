From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Mon, 12 Jan 2015 13:08:41 +0000
Message-ID: <5672.c69566974@nixpkgs.nixlore.dev>
In-Reply-To: <5672@nixpkgs.nixlore.dev>
References: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672#issuecomment-69566974
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is `super` and what is `mkDerivation` (apparently it's not the usual `mkDerivation`)? (I have no idea what this code does...)

In general, overrides are an ugly hack that we probably should not rely on too much. For instance, they prevent garbage collection because they keep the arguments to a function alive after the function has been called.
