From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird Behaviour after trying to switch TTYs
Date: Sat, 04 Nov 2017 17:20:59 +0000
Message-ID: <21497.c341914336@nixpkgs.nixlore.dev>
In-Reply-To: <21497@nixpkgs.nixlore.dev>
References: <21497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21497#issuecomment-341914336
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same issue after installing NixOS 17.09 on an old notebook. It appears to be a known bug of the driver for the Intel video chipset. The workaround is to add this to your `configuration.nix`:

```nix
{ boot.kernelParams = [ "video=SVIDEO-1:d" ]; }
```
