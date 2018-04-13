From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 15:16:49 +0000
Message-ID: <38727.c381168492@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381168492
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change other than complaining about a missing locale (which is weird because en_US.UTF-8 is my default locale anyway). Still works:

```
env -i PATH=$PATH HOME=$HOME DISPLAY=$DISPLAY LANG=en_US.UTF-8 result/bin/pwsafe 
Couldn't load locale, falling back to default
Current locale doesn't support UTF-8
pwsafe:[30465]: PWSprefs - using existing config file: /home/uli//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[30465]: Couldn't load default language catalog for Chinese
pwsafe:[30465]: Couldn't load default language catalog for Danish
pwsafe:[30465]: Couldn't load default language catalog for Dutch
pwsafe:[30465]: Couldn't load default language catalog for French
pwsafe:[30465]: Couldn't load default language catalog for German
pwsafe:[30465]: Couldn't load default language catalog for Italian
pwsafe:[30465]: Couldn't load default language catalog for Korean
pwsafe:[30465]: Couldn't load default language catalog for Polish
pwsafe:[30465]: Couldn't load default language catalog for Russian
pwsafe:[30465]: Couldn't load default language catalog for Spanish
pwsafe:[30465]: Couldn't load default language catalog for Swedish
pwsafe:[30465]: Selected language: menu id= 10245
```
