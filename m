From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython-4.0 expression is not used
Date: Sat, 20 Apr 2019 20:31:24 +0000
Message-ID: <54235.c485165954@nixpkgs.nixlore.dev>
In-Reply-To: <54235@nixpkgs.nixlore.dev>
References: <54235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54235#issuecomment-485165954
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't built wxPython-4.0, I get:

```
sh: which: not found
Error building
ERROR: failed building wxWidgets
Traceback (most recent call last):
  File "build.py", line 1321, in cmd_build_wx
    wxbuild.main(wxDir(), build_options)
  File "/build/wxPython-4.0.4/buildtools/build_wxwidgets.py", line 500, in main
    exitIfError(wxBuilder.build(dir=buildDir, options=args), "Error building")
  File "/build/wxPython-4.0.4/buildtools/build_wxwidgets.py", line 85, in exitIfError
    raise builder.BuildError(msg)
buildtools.builder.BuildError: Error building
```

Unfortunately, only version 4 supports python3+ so would be great to get working!

Edit: after adding ‘which’ to nativeBuildInputs, I now get the same error as #55426
