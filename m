From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Wed, 08 Jun 2016 16:41:56 +0000
Message-ID: <9250.c224651280@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-224651280
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, one actual bug/issue with this is that when defining user units, there's no equivalent to`source ${config.system.build.setEnvironment}`, without which a bunch of stuff doesn't work, like connecting to dbus. See for example various people's configs linked from https://github.com/NixOS/nixpkgs/issues/15807
