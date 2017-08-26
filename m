From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Would an additional platform check GHC version for Windows Subsystem for Linux make sense?
Date: Sat, 26 Aug 2017 11:20:25 +0000
Message-ID: <28471.c325116702@nixpkgs.nixlore.dev>
In-Reply-To: <28471@nixpkgs.nixlore.dev>
References: <28471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28471#issuecomment-325116702
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, a different platform is kinda overkill. The way to currently detect if the user is running Linux or not is by inpecting the `/proc/version` file and see if it contains the string `Microsoft` in it.

I was thinking about adding a check for GHC8+
