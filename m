From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: add secretKeyFile option
Date: Mon, 10 Apr 2017 08:08:20 +0000
Message-ID: <24755.c292878673@nixpkgs.nixlore.dev>
In-Reply-To: <24755@nixpkgs.nixlore.dev>
References: <24755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24755#issuecomment-292878673
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk thanks for looking after it. If i understand the code correctly then this breaks backwards compatibility, right? `secretKey` will no longer be used. Because the secretKey argument in Bepasty is only the seed for generating safe session cookies ( http://bepasty-server.readthedocs.io/en/latest/quickstart.html#bepasty.config.Config.SECRET_KEY ) i'd rather have a fallback mechanism, e.g. if secretKeyFile is unset use secretKey.


Edit: nevermind, saw the fallback is implemented down below 👍  code looks good.
