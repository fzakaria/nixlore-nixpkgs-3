From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aspellWithDicts fails when running aspell
Date: Wed, 16 Aug 2017 15:07:49 +0000
Message-ID: <28318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28318
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a line in my shell.nix as follows.

```
aspell = nixpkgs.aspellWithDicts (ps : with ps; [ en ]); 
```

which is then also added to buildInputs.

When running `aspell` in the shell session, it errors on any file with:

```
> aspell -c myfile.tex
Error: The file "/nix/store/hrs9m81c6d7nf31azni9mi9kvss67g8f-aspell-dicts/lib/aspell/iso-8859-1.cset" can not be opened for reading.
```

@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28318
