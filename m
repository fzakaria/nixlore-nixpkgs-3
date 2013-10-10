From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 10 Oct 2013 22:17:43 +0000
Message-ID: <834.c26096433@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-26096433
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking at the wrapped ipython I see that it uses the python binary directly rather than the wrapped version, is that the problem?

```
$ head -1 /nix/store/cgc0vcmmzqv6z9pw6kijkdyyw0v7mpxw-ipython-1.1.0/bin/.ipython-wrapped
#!/nix/store/1i5rd0mp4x57gzjii9z2pg3mjgzj95q6-python-2.7.5/bin/python2.7
```

Do we need to modify wrapPythonPrograms: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh#L8 or should that already pick up the wrapped python?
