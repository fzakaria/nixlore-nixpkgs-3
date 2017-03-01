From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Wed, 01 Mar 2017 13:45:39 +0000
Message-ID: <23282.c283343278@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-283343278
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken here: https://github.com/NixOS/nixpkgs/pull/22987 and I'm seeing extremely suspicious behavior:

1. With master, build NixOS/security, see it fail (note you'll need to update the depsSha.)
2. Revert PR #22987 
3. Build NixOS/security, see it pass
4. Unrevert PR #22987 
5. Build NixOS/security, see it doesn't need to rebuild, the previous build worked fine!
