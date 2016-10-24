From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Mon, 24 Oct 2016 18:20:22 +0000
Message-ID: <15931.c255822580@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-255822580
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the solution suggested previously is not viable. I skimmed through the `__FILE__` occurrences in boost headers, and realized that there are a lot of macro definitions using `__FILE__`, some of which are to be used outside of boost. Thus, if we substitute `__FILE__` with  `__NIX_FILE__` (defined in every boost header) and someone later uses it in client code (which doesn't know about `__NIX_FILE__`), abort messages will become really confusing.
