From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 22:08:36 +0000
Message-ID: <35543.c368668390@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368668390
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anywhere where nativeBuildInputs makes more sense as depsBuildHost?

`stdenv.cc` works by making the C compiler a `defaultNativeBuildInput`. That C compiler runs on the build platform, and targets the host platform. Whenever we use a tool the normal way, as a `nativeBuildInput`, it's targeting our host platform.
