From: "johnthacker" <johnthacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Tue, 22 Dec 2026 01:19:37 +0000
Message-ID: <573961.c7932846258@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-7932846258
X-GitHub-Login: johnthacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a Wireshark core developer, I can tell you that it is next to impossible for us to use GnuTLS, for example, instead of libgcrypt. GnuTLS allows one to disable at the system level insecure features like PKCS #1 v1.5 padding which are mandatory in TLS 1.2. That's because it's a high level library used for making TLS connections, and is an understandable security mechanism.

It's just not acceptable for an analysis tool like Wireshark to have old captures, including in our unit tests, where the keys are provided, completely fail on hosts because of such a system setting. We're not trying to secure anything, or set up TLS sessions, but trying to decrypt. OpenSSL has the same issue where weak ciphers can be disabled at the system level, in addition to an incompatible license. On both these libraries disabling these weak features makes them impossible to use even for decryption only, not actually negotiating a session. They are simply too "high level," and intended for a different purpose than cryptanalysis. I don't see that changing.

https://gitlab.com/wireshark/wireshark/-/commit/553f2020a60eb080e77f74057acb4a3b7d05205b

It seems to me that the security issues mentioned in the original post are about GPG, not about libgcrypt itself.
