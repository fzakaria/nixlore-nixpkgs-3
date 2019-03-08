From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cytoscape: bump 3.6.1 -> 3.7.1
Date: Fri, 08 Mar 2019 23:05:16 +0000
Message-ID: <56498.c471107112@nixpkgs.nixlore.dev>
In-Reply-To: <56498@nixpkgs.nixlore.dev>
References: <56498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56498#issuecomment-471107112
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg, I would normally use `fetchFromGitHub`, but this is a special case. The current Nix package doesn't compile from source. Rather, it just downloads a gzipped tarball from this URL:

`http://chianti.ucsd.edu/${name}/${name}.tar.gz`

That URL works for version `3.6.1`, but it doesn't work for version `3.7.1`. The equivalent working URL is this:

`https://github.com/cytoscape/cytoscape/releases/download/${version}/${name}.tar.gz`

My update is very conservative, containing the minimal changes required to bump from `3.6.1` to `3.7.1`.

If someone has time, it would definitely be better to get the code like this:

```
  src = fetchFromGitHub {
    owner = "cytoscape";
    repo = "cytoscape";
    rev = "${version}";
    sha256 = "0jqg3mxvgh9w4h9npbzql78ki03ypa5b3pjgwhivlqwwa60sxnn2";
  };
```

And then build from source. But I can't guarantee when I'll be able to make that happen, because it'll mean completely rewriting the package.
