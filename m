From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Fri, 17 Jan 2020 07:49:46 +0000
Message-ID: <66830.c575515416@nixpkgs.nixlore.dev>
In-Reply-To: <66830@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#issuecomment-575515416
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I could do something like
```bash
if [ relevant contents of .libs are also present in $out/lib ]; then
  patchelf --set-rpath $(patchelf --print-rpath $executable | sed -s @$builddir/.libs:@@) $executable
else
  echo "Some libraries were not installed correctly"
  exit 1
fi
```

Would that be better?
