From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Tue, 06 Jun 2017 21:51:47 +0000
Message-ID: <26400.c306628127@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-306628127
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential snag - there are probably packages where some tests rely on access to temporary build files. 
In those cases, you'd either have to disable any such tests, or alternatively the `tested` attribute could redo the whole build.
