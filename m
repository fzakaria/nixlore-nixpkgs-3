From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim quickfix window closing broken in vim-8.1.0146+
Date: Tue, 03 Sep 2019 13:09:03 +0000
Message-ID: <67998.c527450968@nixpkgs.nixlore.dev>
In-Reply-To: <67998@nixpkgs.nixlore.dev>
References: <67998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67998#issuecomment-527450968
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected using `nix run -f . vim -c vim -c :copen -c :cclose` as a test and
2b974b576c6ed8b32316f803e82635203b2177ba is the commit that introduce the behavior
