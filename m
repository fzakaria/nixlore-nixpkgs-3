From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dfhack doesn't put its binaries on the `$PATH`
Date: Thu, 05 Apr 2018 13:46:06 +0000
Message-ID: <38307.c378941413@nixpkgs.nixlore.dev>
In-Reply-To: <38307@nixpkgs.nixlore.dev>
References: <38307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38307#issuecomment-378941413
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dwarf-fortress-packages.dfhack` is not supposed to be used by a user; instead one should use flags in `dwarf-fortress` as you've done in you `hacked` derivation. For example,

```
environment.systemPackages = [ dwarf-fortress.override { enableDFHack = true; } ];
```
