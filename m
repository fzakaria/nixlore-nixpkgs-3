From: "shospodarets" <shospodarets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add new dep on at_spi2_atk
Date: Fri, 26 Jan 2018 14:28:20 +0000
Message-ID: <33062.c360798843@nixpkgs.nixlore.dev>
In-Reply-To: <33062@nixpkgs.nixlore.dev>
References: <33062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33062#issuecomment-360798843
X-GitHub-Login: shospodarets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed the Chrome on Cent OS using:
```
$ curl https://intoli.com/install-google-chrome.sh | bash
# from https://intoli.com/blog/installing-google-chrome-on-centos/
```
The version:
```
$ google-chrome-stable --version
Google Chrome 64.0.3282.119
```
The issue:
```
> Cannot start ChromeHeadless
> .../node_modules/puppeteer/.local-chromium/linux-526987/chrome-linux/chrome: error while loading shared libraries: libatk-bridge-2.0.so.0: cannot open shared object file: No such file or directory
```

Not fully sure, the issue is expected to be fixed soon (next version of google-chrome-stable), or the dependency should be added?
Discussed in https://github.com/GoogleChrome/puppeteer/issues/765 @sangaline
