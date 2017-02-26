From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Sun, 26 Feb 2017 14:08:44 +0000
Message-ID: <21093.c282558327@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#issuecomment-282558327
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now I forgot to update the PR. I've added `libxkbcommon` and set a path for it as well.

```
$ $(nix-build -A mendeley)/bin/mendeleydesktop
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
QSslSocket: cannot call unresolved function d2i_X509
QSslSocket: cannot call unresolved function d2i_X509
QSslSocket: cannot call unresolved function d2i_X509
QObject::connect: Cannot connect (null)::stateChanged(QNetworkSession::State) to QNetworkReplyHttpImpl::_q_networkSessionStateChanged(QNetworkSession::State)
QSslSocket: cannot call unresolved function SSLv23_client_method
QSslSocket: cannot call unresolved function SSL_CTX_new
QSslSocket: cannot call unresolved function SSL_library_init
QSslSocket: cannot call unresolved function ERR_get_error
QSslSocket: cannot call unresolved function ERR_get_error
QSslSocket: cannot call unresolved function d2i_X509
QSslSocket: cannot call unresolved function d2i_X509
QSslSocket: cannot call unresolved function d2i_X509
QLayout: Attempting to add QLayout "" to ToolBarActionWidget "", which already has a layout
QLayout: Attempting to add QLayout "" to ToolBarActionWidget "", which already has a layout
Qt WebEngine Plugins directory not found. Trying fallback directory... Plugins as for example video codecs MAY NOT work.
Crash handler wrote minidump /home/freddy/.local/share/data/Mendeley Ltd./Mendeley Desktop/minidumps/0506ac28-1a2e-2bd5-70e6449e-59e666cc.dmp
Segmentation fault
```
