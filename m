From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.basemap: Python interpreter cannot import basemap
Date: Wed, 05 Apr 2017 12:13:51 +0000
Message-ID: <24621.c291842531@nixpkgs.nixlore.dev>
In-Reply-To: <24621@nixpkgs.nixlore.dev>
References: <24621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24621#issuecomment-291842531
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a funny one. The following does function:
```
nix-shell -p 'python.withPackages(ps: with ps; [basemap])'  --pure --run "python -c 'import mpl_toolkits.basemap'"
```

Also, when I fix the expression to build a wheel like we normally do I can import it as well. Seems like that's the proper fix :)
