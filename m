From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Thu, 09 Feb 2017 13:27:16 +0000
Message-ID: <22570.c278640013@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-278640013
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, @FRidh, your patch doesn't seem to solve my problem; the nix-store appears to use timestamp 1, not 0, for its files:

```
edanaher@chileh:/nix/store/6pizxkhd6aw22hqp6rjbyhdr0v50xica-python3-3.5.2/lib/python3.5$ stat /nix/store/6pizxkhd6aw22hqp6rjbyhdr0v50xica-python3-3.5.2/ | grep Modify
Modify: 1969-12-31 19:00:01.000000000 -0500
```
Though tweaking your patch to set the timestamp to 1 doesn't appear to work either; I'll keep digging today.

_edit_: Actually, setting the timestamp to 1 helps; however, some files appear to still have the actual timestamps embedded.  In fact, nvr now loses about half as much time to recompiling as it did before.  I wonder what's wrong with the remaining files...
