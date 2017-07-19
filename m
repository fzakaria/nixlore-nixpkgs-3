From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils fails to build on master
Date: Wed, 19 Jul 2017 11:03:06 +0000
Message-ID: <27475.c316350489@nixpkgs.nixlore.dev>
In-Reply-To: <27475@nixpkgs.nixlore.dev>
References: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-316350489
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like something somewhere is setting `POSIXLY_CORRECT` env variable which affects bash behaviour [gist](https://gist.github.com/pbogdan/a03eba28b2e6ae86f4ebeb150f41491d)
**EDIT** seems that's coming from the `configure` script of mailutils
