From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Wed, 20 May 2020 13:10:53 +0000
Message-ID: <79469.c631463950@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-631463950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse settings should work too, if we add a `rawExpression = expr: { _type = "rawExpr"; value = expr; }` function whose value would the generator print literally.
