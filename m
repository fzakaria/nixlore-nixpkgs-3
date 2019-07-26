From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Fri, 26 Jul 2019 17:03:16 +0000
Message-ID: <54485.c515528266@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-515528266
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay - I don't know how things were before :) But I'd like to be able to run applications that depend on locales without having to set an environment variable. I don't mind having to compile everything as I have to do that anyway. Perhaps we could introduce an option to the glibc derivation? I'm happy to have a go, might need some advice on writing a test for it though.

Apps that "Depend on locales" is pretty rare. Usually they just depend on just one locale, or perhaps just UTF-8 support. Where this usually becomes an issue is when the locale-archive on the host system is a different version than the Glibc version we are using. Otherwise detection by Glibc should be automatic.
