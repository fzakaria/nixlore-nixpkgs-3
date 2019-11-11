From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix succeed() with multiple commands
Date: Mon, 11 Nov 2019 07:26:16 +0000
Message-ID: <73189.c552324985@nixpkgs.nixlore.dev>
In-Reply-To: <73189@nixpkgs.nixlore.dev>
References: <73189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73189#issuecomment-552324985
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would that look in python? `yield output` from inside the loop?

i suggest not going more complex than

```python
(status, out) = self.execute(...)
output += out
```
