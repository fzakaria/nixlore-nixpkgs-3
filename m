From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Fri, 29 Dec 2017 03:02:29 +0000
Message-ID: <19741.c354391249@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-354391249
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a way to make `dependency:go-offline` work any more reliably: the problem is that some plugins don't declare their dependencies but instead inject them at runtime.

I've had the same problem with Leiningen (Clojure build tool based on Maven): https://github.com/technomancy/leiningen/issues/2055
