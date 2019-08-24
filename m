From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Sat, 24 Aug 2019 18:59:41 +0000
Message-ID: <66540.c524573406@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#issuecomment-524573406
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I think I tracked down what is happening with the "no version information available" warning. To begin, this warning is somewhat deceptively named. The warning actually means that an [internal version identifier](https://www.openssl.org/docs/man1.0.2/man3/OPENSSL_VERSION_NUMBER.html), provided through an `SSLeay()` function, does not match what is expected. This warning is [known to occur](https://github.com/openssl/openssl/issues/1631) when you run a binary with an OpenSSL library that it was not built with, because the version identifier includes information such as the [build platform and even when the library was built](https://www.openssl.org/docs/man1.0.2/man3/OPENSSL_VERSION_NUMBER.html). All the warning really tells us is that we are not using the exact copy of OpenSSL that the binary was built with, which is what we want.

Even if the version does match exactly and the built on date and platform is not an issue, we may still get this warning because RHEL (and consequently, CentOS) change the behavior of `SSLeay()` in their OpenSSL libraries, because they believe that ["Some applications perform incorrect (too sensitive) version check and the only way to avoid it is to mask the actual run-time version of OpenSSL built against an old OpenSSL release."](https://bugzilla.redhat.com/show_bug).

Also, I have personally been running this build of SeaDrive without error, and with heavy usage, for the past few days :)

As for `libevent_2_0`, making it a top level package was my first thought as well, so I have no problem with that if it is what people think is best.
