From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Sat, 19 Sep 2020 17:20:45 +0000
Message-ID: <77581.c695334422@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-695334422
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I got swept up in the wave of Mozilla layoffs last month, so
my free time has been fully dedicated to a job search instead of updating
this derivation.

The good news is I expect to be done with all of that next week, and --
since I don't have a job -- this is now the top item on my software to-do
list.

If I don't have a pull request ready by this time next week, I'll mail a
vintage Mozilla sticker to the first person to call me out on my failing. 😉

On Sat, Sep 19, 2020, 17:07 Germano Gabbianelli <notifications@github.com>
wrote:

> Hello, any progress on this?
>
> I tried building digikam 7.1.0 from nixos-unstable (I added graphviz,
> imagemagick and x265 to buildInputs) and after a very long compilation it
> failed like this:
>
> [ 93%] Linking CXX executable showfoto
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `QStringRef::split(QChar, QFlags<Qt::SplitBehaviorFlags>, Qt::CaseSensitivity) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/awih3w3lh1idkkc2zsf60z1d0ifv22wd-kcoreaddons-5.73.0/lib/libKF5CoreAddons.so.5.73.0: undefined reference to `QString::split(QString const&, QFlags<Qt::SplitBehaviorFlags>, Qt::CaseSensitivity) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/g8rgxkb290nclz82j38hh8fjxsbpw44m-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QLabel::pixmap(Qt::ReturnByValueConstant) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `Qt::dec(QTextStream&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/cjhjrbj0jypqhz7y366jai7v9gvgf55k-kservice-5.73.0/lib/libKF5Service.so.5.73.0: undefined reference to `QString::splitRef(QChar, QFlags<Qt::SplitBehaviorFlags>, Qt::CaseSensitivity) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Qml.so.5: undefined reference to `QMetaProperty::isRequired() const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/igx53ifhndz1qpbg4h51pxb0ss4y7h33-knotifyconfig-5.73.0/lib/libKF5NotifyConfig.so.5.73.0: undefined reference to `qt_version_tag@Qt_5.15'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Qml.so.5: undefined reference to `Qt::right(QTextStream&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/1c6f8migfylfhwrvz3csb3mnrslkawfq-qtwebengine-5.14.2/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::runUserNotificationRequestCallback(QUrl const&, bool)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `QAbstractSocket::errorOccurred(QAbstractSocket::SocketError)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/libQt5WebChannel.so.5: undefined reference to `Qt::endl(QTextStream&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `Qt::hex(QTextStream&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/igx53ifhndz1qpbg4h51pxb0ss4y7h33-knotifyconfig-5.73.0/lib/libKF5NotifyConfig.so.5.73.0: undefined reference to `QString::split(QChar, QFlags<Qt::SplitBehaviorFlags>, Qt::CaseSensitivity) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/awih3w3lh1idkkc2zsf60z1d0ifv22wd-kcoreaddons-5.73.0/lib/libKF5CoreAddons.so.5.73.0: undefined reference to `QString::splitRef(QRegularExpression const&, QFlags<Qt::SplitBehaviorFlags>) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `QColorSpace::operator QVariant() const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `QRhi::newSampler(QRhiSampler::Filter, QRhiSampler::Filter, QRhiSampler::Filter, QRhiSampler::AddressMode, QRhiSampler::AddressMode, QRhiSampler::AddressMode)@Qt_5_PRIVATE_API'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Qml.so.5: undefined reference to `QMetaType::name() const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/7g8sv9w9kdyvif614jvr0r2sx5b0z200-qtwebchannel-5.15.0/lib/libQt5WebChannel.so.5: undefined reference to `QJsonArray::QJsonArray(QJsonArray&&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/frsdjclamwdk7n2ycd71vc2f25d90ay1-qtdeclarative-5.15.0/lib/libQt5Quick.so.5: undefined reference to `QThread::wait(QDeadlineTimer)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/dq9y4k8lm0ir10b41071w040gz3brm0h-qtlocation-5.15.0/lib/libQt5Positioning.so.5: undefined reference to `QJsonObject::QJsonObject(QJsonObject&&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/cjhjrbj0jypqhz7y366jai7v9gvgf55k-kservice-5.73.0/lib/libKF5Service.so.5.73.0: undefined reference to `QJsonValue::swap(QJsonValue&)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/ip5cxw19qka2d7fq9ck3pc5zddn9ykhv-kxmlgui-5.73.0/lib/libKF5XmlGui.so.5.73.0: undefined reference to `QPushButton::hitButton(QPoint const&) const@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/1c6f8migfylfhwrvz3csb3mnrslkawfq-qtwebengine-5.14.2/lib/libQt5WebEngine.so.5: undefined reference to `QtWebEngineCore::WebContentsAdapter::runGeolocationRequestCallback(QUrl const&, bool)@Qt_5'
> /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: /nix/store/rp26gfdwlfn3ww3m7cls41cnlmc7hbnw-kcodecs-5.73.0/lib/libKF5Codecs.so.5.73.0: undefined reference to `QRegularExpression::anchoredPattern(QStringView)@Qt_5'
> collect2: error: ld returned 1 exit status
> make[2]: *** [core/showfoto/CMakeFiles/showfoto.dir/build.make:481: core/showfoto/showfoto] Error 1
> make[1]: *** [CMakeFiles/Makefile2:19144: core/showfoto/CMakeFiles/showfoto.dir/all] Error 2
> make: *** [Makefile:149: all] Error 2
> builder for '/nix/store/kinibm7kd992pd8wfili976dj1077bns-digikam-7.1.0.drv' failed with exit code 2
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-695312253>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAF5AOLOV4HZNNGUJ4WUQLSGTJMJANCNFSM4KF2DWOA>
> .
>
