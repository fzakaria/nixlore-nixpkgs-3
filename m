From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anki 2.1.15: pkg_resources missing
Date: Thu, 12 Sep 2019 17:18:26 +0000
Message-ID: <68601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68601
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On opening Anki, I get this error
```
Error during startup:
Traceback (most recent call last):
  File "/nix/store/b0vq0zx34ks690gwyhwchws7lrydf5nf-anki-2.1.15/lib/python3.7/site-packages/aqt/main.py", line 46, in __init__
    self.setupAddons()
  File "/nix/store/b0vq0zx34ks690gwyhwchws7lrydf5nf-anki-2.1.15/lib/python3.7/site-packages/aqt/main.py", line 657, in setupAddons
    import aqt.addons
  File "/nix/store/b0vq0zx34ks690gwyhwchws7lrydf5nf-anki-2.1.15/lib/python3.7/site-packages/aqt/addons.py", line 9, in <module>
    import markdown
  File "/nix/store/knq8798kl0xzzr7ii4bchskg1c8mq6pj-python3.7-Markdown-3.1.1/lib/python3.7/site-packages/markdown/__init__.py", line 25, in <module>
    from .core import Markdown, markdown, markdownFromFile
  File "/nix/store/knq8798kl0xzzr7ii4bchskg1c8mq6pj-python3.7-Markdown-3.1.1/lib/python3.7/site-packages/markdown/core.py", line 29, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
My guess is the fix would be similar to #68484 (add `setuptools`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68601
