From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: load default inputs and functions before setup hooks
Date: Mon, 26 Jun 2017 10:41:14 +0000
Message-ID: <26844.c311024605@nixpkgs.nixlore.dev>
In-Reply-To: <26844@nixpkgs.nixlore.dev>
References: <26844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26844#issuecomment-311024605
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem here is the order in variables like $PATH. Currently we append in addToSearchPathWithCustomDelimiter, so the first input has the highest priority – in there we probably do want the first user input going first in $PATH and the last stdenv-induced package to go last. However, the setup hook actions seem to make most sense to get run in "reverse" order, at least in the sense that stdenv hooks are run before user hooks.

OK. In that case, I'm happy to continue stuffing my setup hooks into `postHook`.
