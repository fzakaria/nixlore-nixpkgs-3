From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtWebKit needs to be deprecated
Date: Sun, 30 Dec 2018 15:59:11 +0000
Message-ID: <53079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53079
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtWebKit was deprecated in Qt 5.6. We are now using an outdated unofficial port:

https://github.com/NixOS/nixpkgs/blob/b0705bcbcebfea359643112fd200b549035d9503/pkgs/development/libraries/qt-5/5.12/default.nix#L40-L49

In some cases, applications already provide support for using QtWebEngine instead, we just need to enable it. The advantage of using QtWebEngine is that it is supported by the Qt upstream.

This issue is to track progress (or lack thereof) in deprecation of QtWebKit.

Overview
========

Legend: ✔︎ - dependency can be removed, ✘ - no straightforward solution was found, **?** - dependency can be removed at a cost

* [x] apitrace - ✔︎ judging by upstream git master it doesn't need qtwebkit
* [ ] apmplanner2
* [x] bibletime - **#125162**
* [ ] blink - python
* [ ] cadence - python
* [x] calibre - **#79608** **#92118**
* [ ] calligra - #102490 **?** ["QWebPage needed for webpage plugin"] (https://github.com/KDE/calligra/blob/2c601b660e8845ca3ffeeb1509db386bfcddec70/CMakeLists.txt#L1023)
* [ ] capybara-webkit - ruby
* [ ] cb2bib - ✔︎ https://www.molspaces.com/cb2bib/doc/overview/ Requirements: "QtWebKit or QtWebEngine library (optional) to compile cb2Bib Annote viewer"
* [x] copyq - **#130670**
* [ ] brewtarget - ✔︎ qtwebkit is not in the list of the dependencies
* [x] digikam - **#53083**
* [x] freecad - **#98845**
* [x] frescobaldi - **#76889**
* [x] ghostwriter - **6b73aa91e0438f5d84c1d4d1ff1e648b9f554d29**
* [ ] google-musicmanager - ✘ see comment below
* [x] golden-cheetah - **#76172**
* [ ] goldendict - ✘ https://github.com/goldendict/goldendict/issues/677
* kde
  * [ ] alkimia - **#201953**
  * [x] k3b - **#103164**
  * [x] kdenlive - 2ff2ef1a52acb7264f014e6f77bfe2c4776a78e4
  * [x] kdevelop5 - ✔︎ both QtWebKit and QtWebEngine are supported https://github.com/KDE/kdevelop/blob/5e17ba4cd7a50816825a279c70a6b1c64a701926/kdevplatform/documentation/CMakeLists.txt#L3-L16
  * [ ] kdewebkit - **#201953**
  * [ ] kmymoney - **#201953**
  * [ ] kreport - #102490 https://phabricator.kde.org/T3565
  * [ ] konqueror - #102490
  * [x] marble - **#94826**
  * [x] messagelib - c2366ae35036be6e1b26ec36ad6c9cf4d346ed27
  * [ ] rocs - #102490
* [ ] kexi - ✘ upstream task https://phabricator.kde.org/T10389
* [x] ksysguard, libksysguard - 505f0c2232b9b09b259e2c3279fd3c0d5a67cbfb
* [ ] lsd2dsl
* [ ] mendeley - ✔︎ our current expression depends on both qtwebkit and qtwebengine, AUR manages with qtwebengine only https://aur.archlinux.org/packages/mendeleydesktop/
* [x] merkaartor -  **#135925**
* [ ] mindforger - **#122476**
* [ ] minizincide - expression we have depends on both `qtwebengine` and `qtwebkit`
* [x] musescore - **#52835**
* [ ] mythtv - ✘ https://github.com/MythTV/mythtv/blob/master/mythtv/configure#L6526
* [x] nextcloud-client - **#75202**
* [ ] nixnote2 - ✔︎ should be already using QtWebEngine https://github.com/notepadqq/notepadqq/projects/1
* [x] nmapsi4 - **#59266**
* [x] notepadqq - ✔︎ should be using qtwebengine already https://github.com/notepadqq/notepadqq/blob/master/README.md#build-it-yourself
* [ ] oilrush
* [ ] openshot-qt - ✔︎ OpenShot/openshot-qt#3604
* [x] owncloud-client - **#75206**
* [x] p4v - **#110168**
* [ ] phantomjs2 - ✘ https://github.com/ariya/phantomjs/issues/14366
* [x] psi-plus - 8f5bafe599fff1917130d2fa8cc7080bfc44ed2e
* [x] rstudio - **#59512**
* [ ] shotcut - ✘ https://forum.shotcut.org/t/is-that-any-plan-for-porting-from-qt-webkit-to-qt-webengine/5816
* [ ] scudcloud - ✘ python, abandonware https://github.com/raelgc/scudcloud/issues/628
* [ ] sigil - ✘ no port to QtWebEngine so far
* [x] skrooge - **#55930**
* [ ] sleepyhead - ✔︎ very light use of QWebView can be fixed to use QtWebEngine with some simple patches from https://gitlab.com/sleepyhead/sleepyhead-code/merge_requests/21
* [ ] smtube - ✘ no traces of QtWebEngine support in svn trunk
* [ ] subsurface - **?**  "QtWebKit is needed, if you want to print"
* [x] supercollider - **#63812**
* [ ] swift-im - ✘ dependency on QtWebKit is mentioned in https://github.com/swift/swift/blob/master/README.md and https://wiki.xmpp.org/web/Summer_of_Code_2017#Design_a_Chat_View_Free_of_QtWebKit.2FQtWebEngine
* [ ] teamviewer - ✘ checked version 15.0.8397: still links to libQt5WebKitWidgets.so.5 libQt5WebKit.so.5
* [x] toggldesktop - **#54587**
* [ ] trojita - ✘ https://bugs.kde.org/show_bug.cgi?id=365299
* [ ] qlandkartegt - ✘ abandonware
* [ ] qmc2 - ✘ no traces of QtWebEngine support in SVN trunk
* [x] qsyncthingtray - supports `qtwebkit` optionally
* [ ] qtwebkit-plugins
* [ ] quiterss - **?** migrate to https://github.com/QuiteRSS/quiterss2 ?
* [ ] wkhtmltopdf - ✘ https://github.com/wkhtmltopdf/wkhtmltopdf/issues/3391, needs to be ported to qt5 though
* [x] yacas - **https://github.com/NixOS/nixpkgs/pull/147826**
* [x] zeal - ✔︎ https://github.com/zealdocs/zeal/pull/1125

How to help?
============

1. Take an open item from the list that doesn't have a comment, google "\<itemname\> qtwebengine" and "\<itemname\> qtwebkit". Report what you find (or add a comment if you can edit the post).
2. Take an open item from the list that does have a comment and ping a maintainer if the fix is possible. Alternatively try fixing it yourself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53079
