From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (staging) systemd fails to cross compile to arm
Date: Sun, 03 May 2020 10:54:10 +0000
Message-ID: <86644.c623091068@nixpkgs.nixlore.dev>
In-Reply-To: <86644@nixpkgs.nixlore.dev>
References: <86644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86644#issuecomment-623091068
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the workaround doesn't seem to be enough and I've switched it to

```
    #(if !stdenv.hostPlatform.isEfi then "-Dgnu-efi=false" else "-Dgnu-efi=true")
    "-Defi=false"
```
