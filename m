From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 1548973 Hotfix (addons disabled due to expired intermediate certificate)
Date: Sat, 04 May 2019 14:42:03 +0000
Message-ID: <60916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60916
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the hotfix:

I didn't want to turn on user studies and it didn't seem to be pulling the hotfix immediately anyway, so I did some digging and found the hotfix installer at https://normandy.cdn.mozilla.net/api/v1/recipe/.

Search for `"name": "Hotfix: Update XPI signing intermediate [Bug 1548973]",` and then install the xpi from the `addonUrl` field. **I don't know how supported this method is but it worked for me.  I cannot guarantee user support, so if you can't figure things out yourself/don't consider yourself a power user it's probably a bad idea to rely on this** That said, strictly on topic issues (this isn't really a mozilla issue tracker) will be handled on a best effort basis.

Example url: `https:// storage.googleapis.com /moz-fx-normandy-prod-addons/extensions/hotfix-update-xpi-intermediate@mozilla.com-1.0.2-signed.xpi`

Edit: see later in thread for some vague clarification from Mozilla about community workarounds, which FWIW is more or less a reasonable under the circumstances. Likely to attempt to reduce support load. TL;DR: caveat emptor. (nothing has changed)

Edit2: Fixed typo: `addonIUrl` -> `addonUrl`

Edit3: For those coming to this issue from other sources: Nixpkgs currently runs firefox 66. For those on an older version where the normandy xpi does not work (unsure if user error, or version incompatibility - have not tested it myself) a more involved workaround that is mentioned in the issue tracker is to extract the certificate from the XPI and manually import it into the certificate store. E.g. https://bugzilla.mozilla.org/show_bug.cgi?id=1549078#c71

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60916
