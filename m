From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub not supporting tag as rev when fetching submodules
Date: Thu, 01 Jun 2017 17:22:55 +0000
Message-ID: <26302.c305562101@nixpkgs.nixlore.dev>
In-Reply-To: <26302@nixpkgs.nixlore.dev>
References: <26302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26302#issuecomment-305562101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you use `fetchSubmodules = true;` it will use `fetchgit` behind the scene. This means you have to use:

```
rev = "refs/tags/v${version}";
```

instead.
