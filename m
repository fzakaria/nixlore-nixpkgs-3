From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom-beta: fix build
Date: Tue, 26 Jun 2018 18:44:45 +0000
Message-ID: <42622.c400421680@nixpkgs.nixlore.dev>
In-Reply-To: <42622@nixpkgs.nixlore.dev>
References: <42622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42622#issuecomment-400421680
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so that was the problem. Why not use the `pname` variable?

```
$out/share/${pname}/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
```

I don't really like the idea of introducing a new argument for something that we already know.
