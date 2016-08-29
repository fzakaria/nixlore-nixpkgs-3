From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Mon, 29 Aug 2016 22:00:01 +0000
Message-ID: <18102.c243270881@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243270881
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it was correct, reason being, I've seen these sorts of things on fractalide whereby the cargo deps don't change and thus the system still compiles correctly. The correct procedure is to `nix-collect-garbage` (after deleting the `result`) and then you'll know.
