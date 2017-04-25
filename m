From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoPackage doesn't skip testdata/
Date: Tue, 25 Apr 2017 23:36:53 +0000
Message-ID: <25213.c297195535@nixpkgs.nixlore.dev>
In-Reply-To: <25213@nixpkgs.nixlore.dev>
References: <25213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25213#issuecomment-297195535
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah I'm using

```bash
        local filter
        filter="or (gt (len .GoFiles) 0) (gt (len .CgoFiles) 0)"
        if [[ "$type" == test ]]; then
          filter="$filter (gt (len .TestGoFiles) 0) (gt (len .XTestGoFiles) 0)"
        fi
        filter="$filter"
        go list -f "{{if $filter}}{{.ImportPath}}{{end}}" "$goPackagePath/..." \
          | grep -v "/vendor/"
```

which seems to work for my packages, haven't tried it with anyone else's.
