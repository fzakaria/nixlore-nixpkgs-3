From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt: update to 5.12.3
Date: Tue, 23 Apr 2019 17:26:56 +0000
Message-ID: <57042.c485898337@nixpkgs.nixlore.dev>
In-Reply-To: <57042@nixpkgs.nixlore.dev>
References: <57042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57042#issuecomment-485898337
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a first stab at upgrading qt 5.12.0 to 5.12.3. The patches for base are adapted to apply. However, qtbase does not compile yet: it fails at the configuration step.

Qt 5.12.1 has removed the `-xkbcommon_evdev` flag. See c3226bd5cc6bf009d2fb3c233a09f3ef5cf618e9 and 28fd625873f9bb191cb10a2a36a1b974c6e8c97e and QTBUG-65503.

https://github.com/vandenoever/nixpkgs/commit/8bf128e075c4ee537bebd7ef366007eb994cab73

I'm stuck but perhaps you or @ttuegel have a clue how to continue.
