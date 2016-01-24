From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document policy on `config` options
Date: Sun, 24 Jan 2016 18:42:27 +0000
Message-ID: <12596.c174328653@nixpkgs.nixlore.dev>
In-Reply-To: <12596@nixpkgs.nixlore.dev>
References: <12596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12596#issuecomment-174328653
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my own thoughts are exactly the same, i.e. we already have various flags in packages themselves which can be set by `override`, and if this can be done with just that there's no need for an additional `config` option.

On the other hand an argument for more mass usage is pointed out by @a1russell at https://github.com/NixOS/nixpkgs/pull/12339/files#discussion_r50638513. It comes down to `config` options being easier to find, because of lines like `withX = config.foo.withX or true`. I can see advantages of that (though arguably the core problem there is lack of tooling to browse package options conveniently), 

cc @edolstra as the project man-in-charge ~_^
