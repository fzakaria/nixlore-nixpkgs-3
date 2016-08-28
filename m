From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotero not working with latest firefox version
Date: Sun, 28 Aug 2016 09:37:05 +0000
Message-ID: <18055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18055
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Zotero does not start on NixOS unstable
### Steps to reproduce
- check you have both firefox and zotero updated (like `nixos-rebuild switch --upgrade`)
- launch zotero: `zotero`
```
TypeError: Proxy.create is not a function
chrome://zotero/content/xpcom/translation/translate_firefox.js:163
Zotero.Translate.DOMWrapper<@chrome://zotero/content/xpcom/translation/translate_firefox.js:163:23
@chrome://zotero/content/xpcom/translation/translate_firefox.js:40:31
makeZoteroContext@file:///nix/store/s4063w30mcp39kkj7ll71qpykrqkh7bs-zotero-4.0.29/libexec/zotero/components/zotero-service.js:255:4
ZoteroService@file:///nix/store/s4063w30mcp39kkj7ll71qpykrqkh7bs-zotero-4.0.29/libexec/zotero/components/zotero-service.js:312:4
XPCOMUtils__getFactory/factory.createInstance@resource://gre/modules/XPCOMUtils.jsm:383:19
loadZotero@resource://gre/modules/addons/XPIProvider.jsm -> file:///home/nixo/.zotero/zotero/jofw9o0d.default/extensions/zotxt@e6h.org/bootstrap.js:47:18
loadEndpoints@resource://gre/modules/addons/XPIProvider.jsm -> file:///home/nixo/.zotero/zotero/jofw9o0d.default/extensions/zotxt@e6h.org/bootstrap.js:579:5
observer.observe@resource://gre/modules/addons/XPIProvider.jsm -> file:///home/nixo/.zotero/zotero/jofw9o0d.default/extensions/zotxt@e6h.org/bootstrap.js:591:9
```
## Technical details

Zotero on nix uses sytem firefox (see here: [zotero-nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/zotero/zotero.sh))
while using it is not supported (same problem here on [zotero forum](https://forums.zotero.org/discussion/61703/zotero-standalone-doesnt-start/))
- System: 16.09pre89269.8512747 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre89269.8512747"
- Firefox version: Mozilla Firefox 48.0.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18055
