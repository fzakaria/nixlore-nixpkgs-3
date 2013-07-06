From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (Does not work yet) Build wxMac 2.8.12 on OS X Snow Leopard (10.6.8).
Date: Sat, 06 Jul 2013 23:52:28 +0000
Message-ID: <453.c20563111@nixpkgs.nixlore.dev>
In-Reply-To: <453@nixpkgs.nixlore.dev>
References: <453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453#issuecomment-20563111
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an unfortunate reality of OS X that you need Xcode 4.1 to get the 10.6 SDK. I found a copy of the files themselves here: http://www.jamesgeorge.org/uploads/MacOSX10.6.sdk.zip

I can't work out the license though, so I'm not sure if we can distribute it.

So, once I got the SDK, I tried to compile (had to make a few modifications to the CFLAGS). But then it complained about not having an Objective-C++ compiler. So I try to use `clangStdenv`. Unfortunately, the version we're using won't work with the 10.6 SDK. The 10.6 SDK is required because of the use of the `Cursor` type (as opposed to the newer `NSCursor` type).

I never got the `gcc: error trying to exec 'as': execvp: No such file or directory` error though.

Is there a 2.9 version of wxMac?

I am currently working on getting wxPython 2.9 and wxWidgets 2.9 to build correctly on darwin. Is this helpful? (I have `wxGTK29` building.)
