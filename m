From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] prometheus-*: fixes to deal with goPackages multiple-outputs changes
Date: Sun, 30 Aug 2015 01:08:13 +0000
Message-ID: <9539.c136068368@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539#issuecomment-136068368
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe go-packages is the ideal place at this point in time although we still have a lot of legacy stuff we need to clean up.

As for nativeBuildInputs it depends, is it being used by the build machine or by the machine the package is built for. My best guess is that proto would be used by the build and vim called during execution for the end user. By this logic proto is native and vim is a regular buildInput.
