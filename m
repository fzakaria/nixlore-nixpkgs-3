From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move extensions to separate output
Date: Mon, 31 Dec 2018 12:21:04 +0000
Message-ID: <32817.c450639861@nixpkgs.nixlore.dev>
In-Reply-To: <32817@nixpkgs.nixlore.dev>
References: <32817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32817#issuecomment-450639861
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it will create the output with that name but the `output` prefix will not do anything special. Quite the contrary, it will be confusable with the `output*` variables indirection: users might think that `outputFoo` is a variable that redirects `foo` output to a different one.
