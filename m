From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp_2026*: add {cmake,pkg}ConfigModules and tests
Date: Tue, 29 Dec 2026 12:04:05 +0000
Message-ID: <608481.c8184848142@nixpkgs.nixlore.dev>
In-Reply-To: <608481@nixpkgs.nixlore.dev>
References: <608481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608481#issuecomment-8184848142
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there are only a few packages like this, we could explicitly check in this case?

```
  doInstallCheck = true;
  postInstallCheck = ''
    inpackage=$(find $dev/lib/pkgconfig -type f -name "*.pc" | wc -l)
    inlist=${toString (builtins.length finalAttrs.meta.pkgConfigModules)}
    if [ $inpackage -ne $inlist ]; then
      echo "error: the number of pkg-config files found in this package ($inpackage) does not match the length of the meta.pkgConfigModules list ($inlist)."
      echo "  Ensure meta.pkgConfigModules is complete and build passthru.tests.pkg-config to verify correctness."
      exit 1
    fi
  '';
```

If the number matches and the passthru test passes then we should have both incompleteness and overcompleteness covered.

@ethancedwards8 Or maybe this is something that could be added to `pkgConfigCheckHook` in some form?
