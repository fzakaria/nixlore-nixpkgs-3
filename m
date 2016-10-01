From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sat, 01 Oct 2016 23:36:51 +0000
Message-ID: <18660.c250944288@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-250944288
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main performance impact of the old patch (and probably of your new one) was adding things to `makeOverridable`, therefore effectively growing closure of every function wrapped in it. I'm not sure however, so the first thing to do is probably run the same tests and see if there is any slowdown.
