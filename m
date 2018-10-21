From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cpp: new pkg
Date: Sun, 21 Oct 2018 01:05:32 +0000
Message-ID: <48760.c431630038@nixpkgs.nixlore.dev>
In-Reply-To: <48760@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760#issuecomment-431630038
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not what I mean. Sorry, OpenSSL was a bad example.
The other project I referenced can make OpenSSL optional but it's required for this library.
What I mean is that `ndn-cpp` lists some optional dependencies in the first link I referenced:
```
Optional: libsqlite3 (for key storage)
Optional: OSX Security framework (for key storage)
Optional: Protobuf (for the ProtobufTlv converter and ChronoSync)
Optional: log4cxx (for debugging and log output)
Optional: Doxygen (to make documentation)
Optional: Boost (min version 1.48) with asio (for ThreadsafeFace and async I/O)
```

We could either build with all of those or make them configurable in the nix file. I referenced the other project so that you can see how it could be done.
