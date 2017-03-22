From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file on MacOS
Date: Wed, 22 Mar 2017 22:55:43 +0000
Message-ID: <24211.c288565134@nixpkgs.nixlore.dev>
In-Reply-To: <24211@nixpkgs.nixlore.dev>
References: <24211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24211#issuecomment-288565134
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're going to have to create an [app](https://en.wikipedia.org/wiki/Bundle_(macOS)) [bundle](https://developer.apple.com/library/content/documentation/CoreFoundation/Conceptual/CFBundles/BundleTypes/BundleTypes.html#//apple_ref/doc/uid/10000123i-CH101-SW1). The basic structure is:
```
MyApp.app/
   Contents/
      Info.plist
      MacOS/
        <binary here>
      Resources/
```
Info.plist is tricky, but you can find some examples looking in /Applications/. Here is the source from [Emacs](https://bitbucket.org/mituharu/emacs-mac/src/2c7094c3affa620011b762a7f93268fdf8a7f75e/mac/templates/Info.plist.in?at=master&fileviewer=file-view-default).
