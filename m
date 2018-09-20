From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emby: ensure plugins are writeable
Date: Thu, 20 Sep 2018 11:13:13 +0000
Message-ID: <46959.c423144815@nixpkgs.nixlore.dev>
In-Reply-To: <46959@nixpkgs.nixlore.dev>
References: <46959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46959#issuecomment-423144815
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My blind fix would be something like:

```csharp
File.SetAttributes(targetFile,
    File.GetAttributes(targetFile) & ~FileAttributes.ReadOnly);
```
