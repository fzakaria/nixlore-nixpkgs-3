From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Thu, 06 Dec 2018 02:04:43 +0000
Message-ID: <51236.c444721532@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-444721532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it working either. And I'm not sure about the semantics of the internally used `exec -a`: `exec -a foo bash` works perfectly fine (`$0` = `foo`), but when checking this out with scripts it doesn't work anymore.

Unless there's a simple way I'd suggest fixing the references in the help message via `substituteInPlace`.
