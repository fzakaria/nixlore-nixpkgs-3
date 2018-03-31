From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.2.0 -> 1.2.1
Date: Sat, 31 Mar 2018 00:25:58 +0000
Message-ID: <38153.c377651664@nixpkgs.nixlore.dev>
In-Reply-To: <38153@nixpkgs.nixlore.dev>
References: <38153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38153#issuecomment-377651664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38153&attempt_id=5fb403f2-91fb-4fba-9b76-0661d6cf7e9d)

Attempted: qutebrowser

Partial log (click to expand)
```
dom/Document.h:1092:18: warning: 'logExceptionToConsole' overrides a member function but is not marked 'override' [-Winconsistent-missing-override]
    virtual void logExceptionToConsole(const String& errorMessage, const String& sourceURL, int lineNumber, int columnNumber, PassRefPtr<ScriptCallStack>);
                 ^
dom/ScriptExecutionContext.h:187:18: note: overridden virtual function is here
In file included from page/PageGroup.cpp:31:
In file included from bindings/js/DOMWrapperWorld.h:25:
building of '/nix/store/whr105mgskk4nn9pjbq22lpbm3dwcia4-qtwebkit-5.9.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/56bzfd5ydr2yw5dz22pr56n2973h1b09-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pccgwmq2mcdxxg4ww13cmqc3jd7as76c-qutebrowser-1.2.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pccgwmq2mcdxxg4ww13cmqc3jd7as76c-qutebrowser-1.2.1.drv' failed
```
