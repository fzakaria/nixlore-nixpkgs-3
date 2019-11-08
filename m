From: "angordeyev" <angordeyev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublime3: open new link does not work
Date: Fri, 08 Nov 2019 21:45:42 +0000
Message-ID: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077
X-GitHub-Login: angordeyev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
Sublimetext does not open links in the browser selected as Default in the system. The bug reproduces for the package installation without plugins, see the steps to reproduce below. Also, the same bug appears when plugins to open something in a browser are installed, e.g.: "View in Broser", "Open URL", "Clickable URLs".

I have tested the flatpack version of Sublimetext on NixOS and Sublimetext on Debian. Both opens URLs correctly.

I have traced the system calls, execve is called to open links. I reproduced the same buggy  behavior in a python console pasting:
```python
imports os
os.execve("/run/current-system/sw/bin/xdg-open", ["xdg-open", "https://nixos.org"], <environment variable from the Sublimetext console>)
```
Links are opened correctly using the default system environment:
```python
imports os
os.execve("/run/current-system/sw/bin/xdg-open", ["xdg-open", "https://nixos.org"], os.environ)
```
To get the environment variable from the Sublimetext console:
Press Ctrl+~ to open the console:
```python
import os
os.environ
```
**Fix**
The issue can be fixed in python console removing 'LD_PRELOAD' variable, it looks like it may be the source of the problem. I am kind of stuck here. Any help will be appreciated.

**Environment**
NixOS: 20.03pre196480.8b46dcb3db5 (Markhor) with default KDE
sublime3: sublimetext3-3211

**Steps to reproduce**
1. Create a new file with a text "https://nixos.org"
2. Right-click the text and select "open https://nixos.org" form the context menu
3. The link is not opened in the default browser, KIO client is opened instead.

**Expected behavior**
Link is opened in the default system browser

**Additional context**
Add any other context about the problem here.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
sublime3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73077
