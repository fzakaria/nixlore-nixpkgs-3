From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: fix runtime qt environment
Date: Thu, 12 Jul 2018 20:43:35 +0000
Message-ID: <43426.c404644408@nixpkgs.nixlore.dev>
In-Reply-To: <43426@nixpkgs.nixlore.dev>
References: <43426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43426#issuecomment-404644408
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! Works now for me. Though I get annoying extra output in console:
```
qrc:/qml/SignInWaiting.qml:20:9: QML BusyIndicator: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:26:9: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:203:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:220:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:230:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:259:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:122:21: QML ZoomText: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:20:9: QML BusyIndicator: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:26:9: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:20:9: QML BusyIndicator: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:26:9: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:122:21: QML ZoomText: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:45:21: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:59:21: QML HyperLink: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:122:21: QML ZoomText: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:203:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:220:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:203:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:220:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:203:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:220:21: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:230:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:259:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:230:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:259:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:230:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:259:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:230:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignIn.qml:259:17: QML BorderImageButton: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:20:9: QML BusyIndicator: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:26:9: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:20:9: QML BusyIndicator: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/SignInWaiting.qml:26:9: QML Text: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
CSBConfUI::OnConfStatusChanged  UI_CMD_SHARE_READYqrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior; use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
qrc:/qml/MeetingBottomBar.qml:410:9: QML Rectangle: Detected anchors on an item that is managed by a layout. This is undefined behavior;use Layout.alignment instead.
```
