From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbols to cpp template instantiation
Date: Sun, 06 Jan 2019 17:30:33 +0000
Message-ID: <28896.c451759164@nixpkgs.nixlore.dev>
In-Reply-To: <28896@nixpkgs.nixlore.dev>
References: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896#issuecomment-451759164
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the hardening. The fortify especially.
Adding `hardeningDisable = [ "fortify" ];` to the package solves the problem.
