From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.test.dockerTools: add more tests
Date: Sat, 17 Feb 2018 12:44:47 +0000
Message-ID: <35048.c366439127@nixpkgs.nixlore.dev>
In-Reply-To: <35048@nixpkgs.nixlore.dev>
References: <35048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35048#issuecomment-366439127
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hesitant to pull in a dependency like nginx just for this test; can we find a solution to test `runAsRoot` with less overhead?

It should suffice to just touch a file and then check inside the image if that file is created by root.
