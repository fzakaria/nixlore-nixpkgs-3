From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Wed, 30 Mar 2016 09:09:10 +0000
Message-ID: <13913.c203336391@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-203336391
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding warnings, I think it is the consequences of the chosen build strategy: from the point of view of luarocks, we create new 'tree' for each package. 'Tree' should contain manifest describing whats in, which should be re-created.

After all, say, `penlight` library is available from the th, for example:

```
th> require "pl.url"
{
  unquote : function: 0x410a77b8
  quote : function: 0x410a78d0
}
```
