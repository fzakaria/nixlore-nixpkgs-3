From: "memoricide" <memoricide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir: mix wrapper doesn't play well with ``iex -S mix``
Date: Thu, 05 Jun 2014 02:32:04 +0000
Message-ID: <2830.c45175028@nixpkgs.nixlore.dev>
In-Reply-To: <2830@nixpkgs.nixlore.dev>
References: <2830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2830#issuecomment-45175028
X-GitHub-Login: memoricide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround, surely, is to run

```
iex -S .mix-wrapped
```

however we should put some effort in making `iex -S mix` work because we ought to be consistent with documentation of projects that are nixified.
Maybe we should consider patching `iex` wrapper for this particular usecase even though it's kinda hacky solution?
