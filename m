From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/httpd: extraSubservices cleanup
Date: Sun, 18 Aug 2019 14:33:29 +0000
Message-ID: <66492.c522327105@nixpkgs.nixlore.dev>
In-Reply-To: <66492@nixpkgs.nixlore.dev>
References: <66492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66492#issuecomment-522327105
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis one thought I had was that the `nginx` module has some large advantages over `httpd` in that the `virtualHosts` option in `nginx` is an attribute set and `httpd` is stuck with a list. If `httpd` and `nginx` module options were made more similar (or at least compatible) I think that's one way to make web services more generic (though not the only way).

I'm planning on putting in a PR to migrate the `services.httpd.virtualHosts` to an attribute set like `nginx`, and possibly some other changes to make the two option sets more similar. Let me know if you're interested in that possible PR, or if you have a better idea for making web services more generic as that is a topic I'm quite interested in.
