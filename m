From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Tue, 03 May 2016 15:04:06 +0000
Message-ID: <15095.c216557482@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216557482
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's all correct. I've only seen `fix'`/`__unfix__` used to define an override field like that (including as opposed to using a function bound elsewhere like `overrideObject`), and for this use case `mkObject`  avoids the intermediate `__unfix__` binding by closing over the old function directly.
