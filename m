From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore 3.5.0 -> 3.9.4
Date: Thu, 20 Jul 2017 06:49:56 +0000
Message-ID: <25816.c316613055@nixpkgs.nixlore.dev>
In-Reply-To: <25816@nixpkgs.nixlore.dev>
References: <25816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25816#issuecomment-316613055
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paullucas judging from the `build.sh` and [this commit](https://github.com/EventStore/EventStore/commit/6d8c4fba29b99726154dff0db2c6402c51346f9b) the script tries to extract some info with git and update the `VersionInfo.cs` file. I have no idea whether it is relevant.

Because this patching is not working since we remove `.git`, and because you say the package works fine, I suggest you remove `git` again from the parameters and `buildInputs` and  just leave a note referring to this comment.
