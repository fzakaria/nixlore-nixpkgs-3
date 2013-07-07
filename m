From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add slic3r, tool used in 3d printing
Date: Sun, 07 Jul 2013 22:35:38 +0000
Message-ID: <614.c20578952@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614#issuecomment-20578952
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slic3r has a new release, 0.9.10b. Unfortunately, that fails during tests too. But the errors are different (the tests aren't even run because of uninitialized variable, this happens for all tests):

```
Running Slic3r under Perl >= 5.16 is not supported nor recommended
Use of uninitialized value $deg in numeric eq (==) at /tmp/nix-build-perl-slic3r-0.9.10b.drv-0/git-export/t/../lib/Slic3r/TriangleMesh.pm line 328.
# Looks like your test exited with 255 before it could output anything.
```

I'll try perl 5.14 again and see if that works now (it didn't work in slic3r 0.9.9).
